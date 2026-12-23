#!/usr/bin/env bash
# DVCLhost - Pix dentro da loja: QR Code + copia e cola, as moedas caem sozinhas quando o Pix é pago
L=/var/www/ctrlpanel; E="$L/app/Extensions/PaymentGateways/MercadoPago"
[[ -f "$E/MercadoPagoExtension.php" && -d "$L/themes/DVCL/views" ]] || { echo "Loja da DVCLhost não encontrada nesta VPS."; exit 1; }
[ -f "$E/MercadoPagoExtension.php.original" ] || cp "$E/MercadoPagoExtension.php" "$E/MercadoPagoExtension.php.original"
[ -f "$E/routes.php.original" ] || cp "$E/routes.php" "$E/routes.php.original"
cat > "$E/MercadoPagoExtension.php" <<'FIMDVCL'
<?php

namespace App\Extensions\PaymentGateways\MercadoPago;

use App\Classes\PaymentExtension;
use App\Enums\PaymentStatus;
use App\Models\Payment;
use App\Models\ShopProduct;
use App\Models\User;
use App\Traits\HandlesGatewayPayments;
use Exception;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Redirect;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Http;
use App\Extensions\PaymentGateways\MercadoPago\MercadoPagoSettings;
use Illuminate\Http\RedirectResponse;
use Illuminate\Support\Facades\Cache;

/**
 * Summary of MercadoPagoExtension
 */
class MercadoPagoExtension extends PaymentExtension
{
    use HandlesGatewayPayments;

    public static function getConfig(): array
    {
        return [
            "name" => "MercadoPago",
            "RoutesIgnoreCsrf" => [
                "payment/MercadoPagoWebhook"
            ],
        ];
    }

    public static function getRedirectUrl(Payment $payment, ShopProduct $shopProduct, int $totalPrice): string
    {
        /**
         * For Mercado Pago to work correctly,
         * it is necessary to use SSL and the app.url must start with "https://",
         * this is necessary so that the webhook receives the information and not an error.
         */
        if (!str_contains(config('app.url'), 'https://')) {
            throw new Exception(__('It is not possible to purchase via MercadoPago: APP_URL does not have HTTPS, required by Mercado Pago.'));
        }

        $totalPriceFormatted = (float) self::currencyHelper()->formatForForm($totalPrice, 2);

        $user = Auth::user();
        $user = User::findOrFail($user->id);
        $settings = new MercadoPagoSettings();

        // DVCLhost: Pix direto na hospedagem (QR Code + copia e cola), sem sair da loja
        $pix = self::dvclCriarPix($payment, $shopProduct, $totalPriceFormatted, $user, $settings);
        if ($pix) {
            return route('payment.DvclPix', ['payment' => $payment->id]);
        }

        $url = 'https://api.mercadopago.com/checkout/preferences';
        try {
            $response =  Http::withHeaders([
                'Content-Type' => 'application/json',
                'Authorization' => 'Bearer ' . $settings->access_token,
            ])->post($url, [
                'back_urls' => [
                    'success' => route('payment.MercadoPagoSuccess'),
                    'failure' => route('payment.Cancel'),
                    'pending' => route('payment.MercadoPagoSuccess'),
                ],
                'auto_return' => 'approved',
                'notification_url' => route('payment.MercadoPagoWebhook') . '?source_news=webhooks',
                'payer' => [
                    'email' => $user->email,
                ],
                'items' => [
                    [
                        'title' => "Order #{$payment->id} - " . $shopProduct->name,
                        'quantity' => 1,
                        'unit_price' => $totalPriceFormatted,
                        'currency_id' => strtoupper($shopProduct->currency_code),
                    ],
                ],
                'external_reference' => $payment->id,
                'metadata' => [
                    'credit_amount' => $shopProduct->quantity,
                    'user_id' => $user->id,
                    'ctrl_panel_payment_id' => $payment->id,
                    'crtl_panel_payment_id' => $payment->id,
                ],
            ]);

            if ($response->successful()) {
                return $response->json()['init_point'];
            } else {
                Log::error('MercadoPago Payment: ' . $response->body());
                throw new Exception('Payment failed');
            }
        } catch (Exception $ex) {
            Log::error('MercadoPago Payment: ' . $ex->getMessage());
            throw new Exception('Payment failed');
        }
    }

    static function Success(Request $request): RedirectResponse
    {
        $payment = Payment::findOrFail($request->input('external_reference'));

        self::ensureAuthenticatedPaymentOwner($payment);

        // In some cases, the webhook is received even before the success route.
        if ($payment->status === PaymentStatus::PAID) {
            return Redirect::route('home')->with('success', 'Your payment has already been processed!');
        }

        self::setPaymentProcessing($payment->id);

        return Redirect::route('home')->with('success', 'Your payment is being processed!');
    }

    static function Webhook(Request $request): JsonResponse
    {
        $settings = new MercadoPagoSettings();
        $xSignature = (string) $request->header('x-signature', '');
        $xRequestId = (string) $request->header('x-request-id', '');

        // Validate webhook signature per Mercado Pago documentation
        if (!self::verifyMercadoPagoWebhookSignature($request, $xSignature, $xRequestId, $settings->webhook_secret)) {
            Log::warning('MercadoPago webhook signature verification failed.', [
                'x-signature_present' => $xSignature !== '',
                'x-request-id_present' => $xRequestId !== '',
            ]);
            return response()->json(['success' => false], 403);
        }

        $topic = (string) $request->input('topic', '');
        $action = (string) $request->input('action', '');
        $notificationId = $request->input('data.id', $request->input('id'));

        /**
         * Mercado Pago sends several requests for information in the webhook,
         *  but most are for other types of API, and that is why it is filtered here.
         */
        if (!empty($action) && !str_contains($action, 'payment')) {
            return response()->json(['success' => true]);
        }

        if (!empty($topic) && !in_array($topic, ['payment', 'merchant_order'], true)) {
            return response()->json(['success' => true]);
        }

        if (empty($notificationId)) {
            Log::warning('MercadoPago webhook missing notification id.', [
                'topic' => $topic,
                'action' => $action,
            ]);
            return response()->json(['success' => false], 400);
        }

        try {
            // Mercado pago test API for webhook request validation.
            if ((string) $notificationId === '123456') {
                return response()->json(['success' => true], 200);
            }

            $url = 'https://api.mercadopago.com/v1/payments/' . $notificationId;
            $response = Http::withHeaders([
                'Content-Type' => 'application/json',
                'Authorization' => 'Bearer ' . $settings->access_token,
            ])->get($url);

            if (!$response->successful()) {
                Log::error('MercadoPago webhook fetch failed.', [
                    'notification_id' => $notificationId,
                    'status' => $response->status(),
                    'body' => $response->body(),
                ]);
                return response()->json(['success' => false], 502);
            }

            $mercado = $response->json();
            $status = $mercado['status'] ?? null;
            $ctrlPanelPaymentId = $mercado['metadata']['ctrl_panel_payment_id']
                ?? $mercado['metadata']['crtl_panel_payment_id']
                ?? $mercado['external_reference']
                ?? null;
            if (empty($ctrlPanelPaymentId)) {
                return response()->json(['success' => false], 422);
            }

            $payment = Payment::find($ctrlPanelPaymentId);
            if (!$payment || $payment->payment_method !== 'MercadoPago') {
                Log::warning('MercadoPago webhook payment lookup failed.', [
                    'payment_id' => $ctrlPanelPaymentId,
                    'mercadopago_payment_id' => $mercado['id'] ?? null,
                    'payment_method' => $payment?->payment_method,
                ]);

                return response()->json(['success' => true], 200);
            }

            // Validate payment using external_reference and status
            // MercadoPago converts to local currency, so we trust external_reference + status
            $externalRef = (string) ($mercado['external_reference'] ?? '');
            if ($externalRef !== $payment->id) {
                Log::warning('MercadoPago webhook external_reference mismatch.', [
                    'payment_id' => $payment->id,
                    'mercadopago_payment_id' => $mercado['id'] ?? null,
                    'external_reference' => $externalRef,
                ]);
                return response()->json(['success' => true], 200);
            }

            if ($status === 'approved') {
                self::completePayment($payment->id, (string) ($mercado['id'] ?? null));
            } elseif (in_array($status, ['cancelled', 'canceled', 'rejected', 'refunded', 'charged_back'], true)) {
                Log::warning('MercadoPago webhook canceled or failed payment.', [
                    'payment_id' => $payment->id,
                    'mercadopago_payment_id' => $mercado['id'] ?? null,
                    'status' => $status,
                ]);
                self::setPaymentCanceled($payment->id, (string) ($mercado['id'] ?? null));
            } else {
                self::setPaymentProcessing($payment->id, (string) ($mercado['id'] ?? null));
            }
        } catch (Exception $ex) {
            Log::error('MercadoPago Webhook(IPN) Payment failed.', [
                'error' => $ex->getMessage(),
                'topic' => $topic,
                'action' => $action,
                'notification_id' => $notificationId,
            ]);
            return response()->json(['success' => false], 500);
        }

        return response()->json(['success' => true], 200);
    }

    /**
     * Verify MercadoPago webhook signature using HMAC-SHA256
     * Per documentation: https://developers.mercadopago.com/en/docs/your-integrations/notifications/webhooks
     *
     * @param Request $request The incoming webhook request
     * @param string $xSignature The x-signature header value (format: ts=...,v1=...)
     * @param string $xRequestId The x-request-id header value
     * @param string $secret The webhook secret from settings
     * @return bool True if signature is valid, false otherwise
     */
    protected static function verifyMercadoPagoWebhookSignature(Request $request, string $xSignature, string $xRequestId, ?string $secret): bool
    {
        if (empty($secret) || empty($xSignature) || empty($xRequestId)) {
            Log::warning('MercadoPago webhook signature verification missing required headers/secret.', [
                'secret_present' => !empty($secret),
                'x-signature_present' => !empty($xSignature),
                'x-request-id_present' => !empty($xRequestId),
            ]);
            return false;
        }

        try {
            // Parse x-signature header: format is "ts=...,v1=..."
            $signatureParts = explode(',', $xSignature);
            $ts = null;
            $receivedHash = null;

            foreach ($signatureParts as $part) {
                $keyValue = explode('=', trim($part), 2);
                if (count($keyValue) === 2) {
                    $key = trim($keyValue[0]);
                    $value = trim($keyValue[1]);
                    if ($key === 'ts') {
                        $ts = $value;
                    } elseif ($key === 'v1') {
                        $receivedHash = $value;
                    }
                }
            }

            if (empty($ts) || empty($receivedHash)) {
                Log::warning('MercadoPago webhook signature invalid format.', [
                    'ts_found' => !empty($ts),
                    'v1_found' => !empty($receivedHash),
                ]);
                return false;
            }

            // Extract data.id from query params first, per Mercado Pago docs
            $dataId = (string) ($request->query('data.id') ?? $request->input('data.id') ?? $request->input('id') ?? '');
            if (empty($dataId)) {
                Log::warning('MercadoPago webhook signature verification missing data.id.');
                return false;
            }

            $timestamp = null;
            if (is_numeric($ts)) {
                $timestamp = (int) $ts;
                if ($timestamp > 9999999999) {
                    $timestamp = (int) floor($timestamp / 1000);
                }
            }

            if ($timestamp === null) {
                Log::warning('MercadoPago webhook signature invalid timestamp.', [
                    'ts' => $ts,
                ]);
                return false;
            }

            if (abs(time() - $timestamp) > 300) {
                Log::warning('MercadoPago webhook signature timestamp outside allowed tolerance.', [
                    'ts' => $timestamp,
                    'now' => time(),
                ]);
                return false;
            }

            // Build manifest per documentation: id:[data.id_url];request-id:[x-request-id_header];ts:[ts_header];
            $manifest = "id:{$dataId};request-id:{$xRequestId};ts:{$ts};";

            // Calculate HMAC-SHA256
            $calculatedHash = hash_hmac('sha256', $manifest, $secret);

            // Use hash_equals for timing-safe comparison
            return hash_equals($calculatedHash, $receivedHash);
        } catch (Exception $ex) {
            Log::error('MercadoPago webhook signature verification exception... ', [
                'error' => $ex->getMessage(),
            ]);
            return false;
        }
    }

    /* ===================== DVCLhost • PIX DENTRO DA LOJA ===================== */

    protected static function dvclCacheKey(string $paymentId): string
    {
        return 'dvcl_pix_' . $paymentId;
    }

    /** Cria a cobrança Pix no Mercado Pago e guarda o QR Code. Devolve null se não der (aí usa o checkout normal). */
    protected static function dvclCriarPix(Payment $payment, ShopProduct $shopProduct, float $valor, User $user, MercadoPagoSettings $settings): ?array
    {
        try {
            $expira = now()->addMinutes(30);
            $partes = preg_split('/\s+/', trim((string) $user->name)) ?: ['Cliente'];
            $resp = Http::timeout(20)->withHeaders([
                'Content-Type' => 'application/json',
                'Authorization' => 'Bearer ' . $settings->access_token,
                'X-Idempotency-Key' => 'dvcl-pix-' . $payment->id,
            ])->post('https://api.mercadopago.com/v1/payments', [
                'transaction_amount' => round($valor, 2),
                'description' => 'Pedido #' . $payment->id . ' - ' . ($shopProduct->display ?: $shopProduct->name),
                'payment_method_id' => 'pix',
                'external_reference' => (string) $payment->id,
                'notification_url' => route('payment.MercadoPagoWebhook') . '?source_news=webhooks',
                'date_of_expiration' => $expira->format('Y-m-d\TH:i:s.vP'),
                'payer' => [
                    'email' => $user->email,
                    'first_name' => $partes[0] ?? 'Cliente',
                    'last_name' => count($partes) > 1 ? end($partes) : 'DVCLhost',
                ],
                'metadata' => [
                    'credit_amount' => $shopProduct->quantity,
                    'user_id' => $user->id,
                    'ctrl_panel_payment_id' => $payment->id,
                    'crtl_panel_payment_id' => $payment->id,
                ],
            ]);

            $d = $resp->json();
            $tx = $d['point_of_interaction']['transaction_data'] ?? [];
            if (!$resp->successful() || empty($tx['qr_code']) || empty($d['id'])) {
                Log::warning('DVCLhost Pix: nao gerou o QR, usando o checkout normal.', ['status' => $resp->status(), 'body' => $resp->body()]);
                return null;
            }

            $dados = [
                'mp_id' => (string) $d['id'],
                'codigo' => $tx['qr_code'],
                'qr' => $tx['qr_code_base64'] ?? null,
                'valor' => round($valor, 2),
                'produto' => $shopProduct->display ?: $shopProduct->name,
                'moedas' => $shopProduct->quantity,
                'expira' => $expira->timestamp,
            ];
            Cache::put(self::dvclCacheKey($payment->id), $dados, now()->addHours(3));
            self::setPaymentProcessing($payment->id, $dados['mp_id']);
            return $dados;
        } catch (Exception $ex) {
            Log::warning('DVCLhost Pix: erro ao criar. ' . $ex->getMessage());
            return null;
        }
    }

    /** Tela de pagamento com QR Code e copia e cola */
    public static function DvclPix(Request $request, string $paymentId)
    {
        $payment = Payment::findOrFail($paymentId);
        self::ensureAuthenticatedPaymentOwner($payment);
        if ($payment->status === PaymentStatus::PAID) {
            return Redirect::route('home')->with('success', 'Pagamento confirmado! Suas moedas já estão na conta.');
        }
        $pix = Cache::get(self::dvclCacheKey($payment->id));
        if (!$pix) {
            return Redirect::route('store.index')->with('error', 'Esse Pix expirou. Escolha o pacote de novo pra gerar outro.');
        }
        return view('dvcl-pix', ['payment' => $payment, 'pix' => $pix]);
    }

    /** Confere no Mercado Pago se já pagou; se pagou, solta as moedas na hora */
    public static function DvclPixStatus(Request $request, string $paymentId): JsonResponse
    {
        $payment = Payment::findOrFail($paymentId);
        self::ensureAuthenticatedPaymentOwner($payment);
        if ($payment->status === PaymentStatus::PAID) {
            return response()->json(['status' => 'pago']);
        }
        if ($payment->status === PaymentStatus::CANCELED) {
            return response()->json(['status' => 'cancelado']);
        }
        $pix = Cache::get(self::dvclCacheKey($payment->id));
        if (!$pix) {
            return response()->json(['status' => 'expirado']);
        }

        // não pergunta ao Mercado Pago mais de uma vez a cada 3 segundos por pedido
        if (!Cache::add('dvcl_pix_trava_' . $payment->id, 1, 3)) {
            return response()->json(['status' => 'pendente']);
        }
        try {
            $settings = new MercadoPagoSettings();
            $r = Http::timeout(10)->withHeaders(['Authorization' => 'Bearer ' . $settings->access_token])
                ->get('https://api.mercadopago.com/v1/payments/' . $pix['mp_id']);
            $mp = $r->json();
            $st = $mp['status'] ?? null;
            if ($r->successful() && (string) ($mp['external_reference'] ?? '') === (string) $payment->id) {
                if ($st === 'approved') {
                    self::completePayment($payment->id, (string) $mp['id']);
                    Cache::forget(self::dvclCacheKey($payment->id));
                    return response()->json(['status' => 'pago']);
                }
                if (in_array($st, ['cancelled', 'canceled', 'rejected', 'refunded', 'charged_back'], true)) {
                    self::setPaymentCanceled($payment->id, (string) $mp['id']);
                    return response()->json(['status' => 'cancelado']);
                }
            }
        } catch (Exception $ex) {
            Log::warning('DVCLhost Pix: erro ao conferir. ' . $ex->getMessage());
        }
        return response()->json(['status' => time() > ($pix['expira'] ?? 0) ? 'expirado' : 'pendente']);
    }
}
FIMDVCL
cat > "$E/routes.php" <<'FIMDVCL'
<?php

use Illuminate\Support\Facades\Route;
use App\Extensions\PaymentGateways\MercadoPago\MercadoPagoExtension;

Route::middleware(['web', 'auth'])->group(function () {
    Route::get(
        'payment/MercadoPagoSuccess',
        function () {
            return MercadoPagoExtension::Success(request());
        }
    )->name('payment.MercadoPagoSuccess');

    // DVCLhost: Pix dentro da loja
    Route::get('payment/pix/{payment}', function (string $payment) {
        return MercadoPagoExtension::DvclPix(request(), $payment);
    })->name('payment.DvclPix');
    Route::get('payment/pix/{payment}/status', function (string $payment) {
        return MercadoPagoExtension::DvclPixStatus(request(), $payment);
    })->name('payment.DvclPixStatus');
});


Route::post('payment/MercadoPagoWebhook', function () {
    return MercadoPagoExtension::Webhook(request());
})->name('payment.MercadoPagoWebhook');
FIMDVCL
cat > "$L/themes/DVCL/views/dvcl-pix.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
<style>
    /* nesta tela os efeitos por cima desligados, pra não atrapalhar a leitura do QR Code */
    body > .wrapper::before, body > .wrapper::after { display: none !important; }
    .dpx { position: relative; z-index: 2; max-width: 520px; margin: 0 auto; padding: 14px 4px 40px; }
    .dpx-card { border-radius: 24px; overflow: hidden; text-align: center;
        background: linear-gradient(180deg, rgba(34, 15, 60, .96), rgba(12, 5, 24, .97));
        border: 1px solid rgba(232, 121, 249, .55); box-shadow: 0 0 44px rgba(168, 85, 247, .4); }
    .dpx-topo { padding: 20px 18px 16px; background: radial-gradient(ellipse 80% 120% at 50% 0%, rgba(192, 38, 211, .4), transparent 70%);
        border-bottom: 1px solid rgba(192, 132, 252, .25); }
    .dpx-topo .t { display: inline-flex; align-items: center; gap: 8px; font-size: 12px; font-weight: 900; letter-spacing: 2px; color: #f5d0fe;
        background: rgba(50, 188, 173, .16); border: 1px solid rgba(50, 188, 173, .6); padding: 6px 14px; border-radius: 99px; }
    .dpx-topo h1 { margin: 12px 0 4px; font-size: 22px; font-weight: 900; color: #fff; border: 0 !important; padding: 0 !important; }
    .dpx-topo .p { color: #d8c7f5; font-size: 14px; }
    .dpx-valor { font-size: 40px; font-weight: 900; color: #fff; margin-top: 8px; text-shadow: 0 0 20px rgba(232, 121, 249, .6); }
    .dpx-moedas { display: inline-block; margin-top: 6px; padding: 4px 12px; border-radius: 99px; font-size: 13px; font-weight: 800;
        color: #fde68a; background: rgba(250, 204, 21, .12); border: 1px solid rgba(250, 204, 21, .45); }

    .dpx-corpo { padding: 20px 18px 22px; }
    .dpx-qr { display: inline-block; padding: 12px; border-radius: 18px; background: #fff; box-shadow: 0 0 30px rgba(232, 121, 249, .55); }
    .dpx-qr img { display: block; width: 230px; height: 230px; image-rendering: pixelated; }
    .dpx-dica { margin: 12px 0 16px; color: #c4b5fd; font-size: 13.5px; }
    .dpx-ou { display: flex; align-items: center; gap: 10px; color: #a993cf; font-size: 12px; font-weight: 800; letter-spacing: 2px; margin: 4px 0 12px; }
    .dpx-ou::before, .dpx-ou::after { content: ""; flex: 1; height: 1px; background: rgba(192, 132, 252, .3); }
    .dpx-cod { width: 100%; padding: 12px; border-radius: 14px; resize: none; height: 74px; font: 12px/1.4 monospace; word-break: break-all;
        color: #e9d5ff; background: rgba(7, 3, 15, .7); border: 1px dashed rgba(192, 132, 252, .55); }
    .dpx-copiar { width: 100%; margin-top: 10px; padding: 15px; border: 0; border-radius: 16px; font-size: 16px; font-weight: 900; color: #fff; cursor: pointer;
        background: linear-gradient(90deg, #7c3aed, #c026d3); box-shadow: 0 8px 24px rgba(192, 38, 211, .5); transition: transform .15s, filter .15s; }
    .dpx-copiar:active { transform: scale(.98); }
    .dpx-copiar.ok { background: linear-gradient(90deg, #16a34a, #22c55e); box-shadow: 0 8px 24px rgba(34, 197, 94, .45); }

    .dpx-status { display: flex; align-items: center; justify-content: center; gap: 10px; margin-top: 18px; padding: 12px; border-radius: 14px;
        font-weight: 800; color: #e9d5ff; background: rgba(168, 85, 247, .12); border: 1px solid rgba(192, 132, 252, .35); }
    .dpx-roda { width: 18px; height: 18px; border-radius: 50%; border: 3px solid rgba(232, 121, 249, .25); border-top-color: #e879f9; animation: dpxGira .9s linear infinite; }
    @keyframes dpxGira { to { transform: rotate(360deg); } }
    .dpx-tempo { margin-top: 8px; color: #a993cf; font-size: 13px; }
    .dpx-tempo b { color: #fff; }

    .dpx-passos { text-align: left; margin-top: 18px; padding: 14px 16px; border-radius: 16px; background: rgba(7, 3, 15, .55); border: 1px solid rgba(192, 132, 252, .2); }
    .dpx-passos b { display: block; color: #fff; margin-bottom: 6px; }
    .dpx-passos ol { margin: 0; padding-left: 20px; color: #d8c7f5; font-size: 14px; line-height: 1.7; }

    .dpx-fim { display: none; padding: 34px 20px 30px; }
    .dpx-fim .i { font-size: 64px; animation: dpxPula .6s ease; }
    @keyframes dpxPula { 0% { transform: scale(.3); opacity: 0; } 70% { transform: scale(1.15); } 100% { transform: scale(1); opacity: 1; } }
    .dpx-fim h2 { margin: 10px 0 6px; color: #fff; font-weight: 900; }
    .dpx-fim p { color: #d8c7f5; margin: 0 0 18px; }
    .dpx-fim a { display: inline-block; padding: 13px 22px; border-radius: 14px; font-weight: 900; color: #fff !important; text-decoration: none !important;
        background: linear-gradient(90deg, #7c3aed, #c026d3); }
    .dpx-seg { margin-top: 14px; color: #8f7bb5; font-size: 12px; }
</style>

<section class="content">
    <div class="container-fluid dpx">
        <div class="dpx-card">
            <div class="dpx-topo">
                <span class="t">💠 PAGAMENTO VIA PIX</span>
                <h1>Pague e as moedas caem na hora</h1>
                <div class="p">{{ $pix['produto'] }}</div>
                <div class="dpx-valor">R$ {{ number_format($pix['valor'], 2, ',', '.') }}</div>
                <span class="dpx-moedas">🪙 {{ Currency::formatForDisplay($pix['moedas'], 0) }} {{ app(App\Settings\GeneralSettings::class)->credits_display_name ?: 'DVCLcoins' }}</span>
            </div>

            <div class="dpx-corpo" id="dpxPagar">
                @if (!empty($pix['qr']))
                    <div class="dpx-qr"><img src="data:image/png;base64,{{ $pix['qr'] }}" alt="QR Code Pix"></div>
                    <div class="dpx-dica">📷 Abra o app do seu banco e escaneie o QR Code</div>
                    <div class="dpx-ou">OU</div>
                @endif
                <textarea class="dpx-cod" id="dpxCod" readonly>{{ $pix['codigo'] }}</textarea>
                <button class="dpx-copiar" id="dpxCopiar" type="button">📋 Copiar código Pix</button>

                <div class="dpx-status" id="dpxStatus"><span class="dpx-roda"></span><span id="dpxTxt">Aguardando o pagamento...</span></div>
                <div class="dpx-tempo">Este Pix vale por <b id="dpxTempo">--:--</b></div>

                <div class="dpx-passos">
                    <b>Como pagar no Pix Copia e Cola:</b>
                    <ol>
                        <li>Toque em <b style="display:inline">Copiar código Pix</b></li>
                        <li>Abra o app do seu banco → <b style="display:inline">Pix</b> → <b style="display:inline">Pix Copia e Cola</b></li>
                        <li>Cole o código e confirme o pagamento</li>
                        <li>Volte aqui: as moedas caem sozinhas ✨</li>
                    </ol>
                </div>
                <div class="dpx-seg">🔒 Pagamento processado com segurança pelo Mercado Pago</div>
            </div>

            <div class="dpx-fim" id="dpxFim">
                <div class="i" id="dpxFimIco">✅</div>
                <h2 id="dpxFimTit">Pagamento confirmado!</h2>
                <p id="dpxFimTxt">Suas moedas já estão na sua conta.</p>
                <a href="{{ route('servers.create') }}" id="dpxFimBtn">🚀 Criar meu servidor</a>
            </div>
        </div>
    </div>
</section>

<script>
(function () {
    const urlStatus = @json(route('payment.DvclPixStatus', ['payment' => $payment->id]));
    const urlLoja = @json(route('store.index'));
    const expira = {{ (int) $pix['expira'] }} * 1000;
    const btn = document.getElementById('dpxCopiar'), cod = document.getElementById('dpxCod');

    btn.addEventListener('click', async () => {
        try { await navigator.clipboard.writeText(cod.value); }
        catch (e) { cod.select(); document.execCommand('copy'); }
        btn.classList.add('ok'); btn.textContent = '✅ Código copiado! Agora cole no app do banco';
        setTimeout(() => { btn.classList.remove('ok'); btn.textContent = '📋 Copiar código Pix'; }, 4000);
    });

    const tempo = document.getElementById('dpxTempo');
    function relogio() {
        const s = Math.max(0, Math.floor((expira - Date.now()) / 1000));
        tempo.textContent = String(Math.floor(s / 60)).padStart(2, '0') + ':' + String(s % 60).padStart(2, '0');
    }
    relogio(); setInterval(relogio, 1000);

    function fim(tipo) {
        document.getElementById('dpxPagar').style.display = 'none';
        document.getElementById('dpxFim').style.display = 'block';
        if (tipo !== 'pago') {
            document.getElementById('dpxFimIco').textContent = '⌛';
            document.getElementById('dpxFimTit').textContent = tipo === 'cancelado' ? 'Pagamento cancelado' : 'Esse Pix expirou';
            document.getElementById('dpxFimTxt').textContent = 'Nada foi cobrado. Escolha o pacote de novo pra gerar outro Pix.';
            const b = document.getElementById('dpxFimBtn'); b.href = urlLoja; b.textContent = '🪙 Voltar pra loja';
        }
    }

    let parado = false;
    async function confere() {
        if (parado) return;
        try {
            const r = await fetch(urlStatus, { headers: { 'Accept': 'application/json' }, cache: 'no-store' });
            const d = await r.json();
            if (d.status === 'pago' || d.status === 'cancelado' || d.status === 'expirado') { parado = true; return fim(d.status); }
        } catch (e) {}
        setTimeout(confere, 4000);
    }
    setTimeout(confere, 3000);
    document.addEventListener('visibilitychange', () => { if (!document.hidden && !parado) confere(); });
})();
</script>
@endsection
FIMDVCL
if ! php -l "$E/MercadoPagoExtension.php" >/dev/null 2>&1; then cp "$E/MercadoPagoExtension.php.original" "$E/MercadoPagoExtension.php"; cp "$E/routes.php.original" "$E/routes.php"; echo "Erro no arquivo, voltei o original."; exit 1; fi
chown -R www-data:www-data "$E" "$L/themes"
(cd "$L" && php artisan optimize:clear >/dev/null 2>&1)
systemctl restart php8.3-fpm 2>/dev/null
echo -e "\033[1;32m[✔]\033[0m Pix dentro da loja ligado! Ao comprar, aparece o QR Code e o código copia e cola."
echo "   Pra voltar ao jeito antigo: cp $E/MercadoPagoExtension.php.original $E/MercadoPagoExtension.php && cp $E/routes.php.original $E/routes.php && cd $L && php artisan optimize:clear"
