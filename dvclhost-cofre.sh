#!/usr/bin/env bash
# DVCLhost - cofre infinito + devolução justa ao apagar servidor (só dias não usados, menos 40%)
L=/var/www/ctrlpanel; T=/tmp/dvcl-cofre; mkdir -p $T
[[ -f "$L/app/Providers/DvclServiceProvider.php" ]] || { echo "Loja da DVCLhost não encontrada nesta VPS."; exit 1; }
cp "$L/app/Providers/DvclServiceProvider.php" "$L/app/Providers/DvclServiceProvider.php.antes"
cat > "$L/app/Providers/DvclServiceProvider.php" <<'FIMDVCL'
<?php

namespace App\Providers;

use App\Events\PaymentEvent;
use App\Models\Server;
use App\Models\Ticket;
use App\Models\TicketComment;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Event;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\ServiceProvider;

/**
 * DVCLhost — extras da loja
 *  1) Cofre de DVCLcoins: o admin (primeira conta) é o cofre. Toda moeda que ENTRA
 *     na conta de alguém (compra, admin mandando, cupom, reembolso) SAI do cofre.
 *     O que o cliente GASTA nos servidores VOLTA pro cofre. O que o próprio dono gasta
 *     também volta na hora. O total nunca muda: é uma fonte que nunca acaba.
 *     Servidor apagado: o cliente recebe de volta só os dias que não usou do período
 *     pago, menos a taxa (TAXA_APAGAR). O dono não recebe nada porque nunca perdeu.
 *  2) Avisos no WhatsApp do dono: ticket novo, resposta de cliente, compra e
 *     cliente novo (pelo serviço dvclhost-avisos, que roda na própria VPS).
 */
class DvclServiceProvider extends ServiceProvider
{
    // true = o que o cliente gasta nos servidores volta pro cofre
    private const VOLTAR_GASTOS = true;

    // taxa sobre os dias NÃO usados que fica com a DVCLhost quando o cliente apaga um servidor
    public const TAXA_APAGAR = 0.40;

    private static ?int $cofreId = null;

    private static function cofreId(): int
    {
        if (!self::$cofreId) {
            self::$cofreId = (int) User::query()->orderBy('id')->value('id') ?: null;
        }
        return (int) self::$cofreId;
    }

    private const PERIODOS = [
        'hourly' => 3600, 'daily' => 86400, 'weekly' => 604800, 'monthly' => 2592000,
        'quarterly' => 7776000, 'half-annually' => 15552000, 'annually' => 31536000,
    ];

    /**
     * Quanto volta pro cliente ao apagar: só os dias que ele NÃO usou do período já pago,
     * menos a taxa. Ex.: plano de 3.000/mês usado 3 dias -> sobram 27 dias = 2.700 -> volta 60% = 1.620.
     * Usou 29 dias -> volta quase nada. Assim apagar nunca dá lucro pro cliente.
     * (valor no formato do banco, ×1000)
     */
    public static function valorDevolvido($srv): int
    {
        if (!is_null($srv->suspended)) {
            return 0;
        }
        $prod = DB::table('products')->where('id', $srv->product_id)->first(['price', 'billing_period']);
        if (!$prod) {
            return 0;
        }
        $total = self::PERIODOS[$prod->billing_period] ?? 2592000;
        $inicio = $srv->last_billed ?? $srv->created_at;
        $usado = $inicio ? max(0, now()->getTimestamp() - \Carbon\Carbon::parse($inicio)->getTimestamp()) : $total;
        $sobra = max(0, min(1, 1 - $usado / $total));
        return (int) floor(((int) $prod->price) * $sobra * (1 - self::TAXA_APAGAR));
    }

    /** Manda o aviso pro serviço local (nunca trava a loja se ele estiver fora). */
    public static function avisar(string $texto): void
    {
        try {
            Http::timeout(3)->connectTimeout(2)
                ->post('http://127.0.0.1:3999/aviso', ['texto' => $texto]);
        } catch (\Throwable $e) {
            // serviço de avisos desligado ou sem WhatsApp conectado: ignora
        }
    }

    private static function avisarDepois(string $texto): void
    {
        if (app()->runningInConsole()) {
            self::avisar($texto);
        } else {
            app()->terminating(fn () => self::avisar($texto));
        }
    }

    public function boot(): void
    {
        // ---------- 1) cofre ----------
        User::updated(function (User $u) {
            $cofre = self::cofreId();
            if (!$cofre) {
                return;
            }
            $antes = (int) $u->getRawOriginal('credits');
            $agora = (int) DB::table('users')->where('id', $u->id)->value('credits');
            $dif = $agora - $antes;
            if ($u->id === $cofre) {
                // o cofre (dono) nunca perde moeda: o que ele gasta nos próprios servidores volta na hora
                if ($dif < 0 && self::VOLTAR_GASTOS) {
                    DB::table('users')->where('id', $cofre)->increment('credits', -$dif);
                }
                return;
            }
            if ($dif > 0) {
                DB::table('users')->where('id', $cofre)->decrement('credits', $dif);
            } elseif ($dif < 0 && self::VOLTAR_GASTOS) {
                DB::table('users')->where('id', $cofre)->increment('credits', -$dif);
            }
        });

        // ---------- servidor apagado: devolve o preço menos a taxa ----------
        Server::deleted(function (Server $srv) {
            try {
                $cofre = self::cofreId();
                if (!$cofre || (int) $srv->user_id === $cofre || !is_null($srv->suspended)) {
                    return; // dono nunca perdeu nada / servidor suspenso não estava pago
                }
                $volta = self::valorDevolvido($srv);
                if ($volta <= 0 || !DB::table('users')->where('id', $srv->user_id)->exists()) {
                    return;
                }
                // sai do cofre e vai pro cliente (direto no banco: não passa pelo User::updated)
                DB::transaction(function () use ($srv, $cofre, $volta) {
                    DB::table('users')->where('id', $srv->user_id)->increment('credits', $volta);
                    DB::table('users')->where('id', $cofre)->decrement('credits', $volta);
                });
                \Illuminate\Support\Facades\Cache::forget('user_credits_left:' . $srv->user_id);
            } catch (\Throwable $e) {
                // nunca trava a exclusão do servidor
            }
        });

        // ---------- 2) avisos ----------
        $url = rtrim((string) config('app.url'), '/');

        Ticket::created(function (Ticket $t) use ($url) {
            $nome = optional(User::find($t->user_id))->name ?? 'cliente';
            self::avisarDepois(
                "🎫 *NOVO TICKET* #{$t->ticket_id}\n\n"
                . "👤 {$nome}\n"
                . "📝 {$t->title}\n"
                . "⚡ Prioridade: {$t->priority}\n\n"
                . mb_strimwidth(strip_tags((string) $t->message), 0, 600, '…') . "\n\n"
                . "🔗 {$url}/admin/ticket/show/{$t->ticket_id}"
            );
        });

        TicketComment::created(function (TicketComment $c) use ($url) {
            if ((int) $c->user_id === self::cofreId()) {
                return; // resposta sua não gera aviso
            }
            $nome = optional(User::find($c->user_id))->name ?? 'cliente';
            // o formulário de resposta manda o id interno do ticket
            $tid = optional(Ticket::find($c->ticket_id))->ticket_id
                ?? optional(Ticket::where('ticket_id', $c->ticket_id)->first())->ticket_id
                ?? $c->ticket_id;
            self::avisarDepois(
                "💬 *RESPOSTA NO TICKET* #{$tid}\n\n"
                . "👤 {$nome}\n\n"
                . mb_strimwidth(strip_tags((string) $c->ticketcomment), 0, 600, '…') . "\n\n"
                . "🔗 {$url}/admin/ticket/show/{$tid}"
            );
        });

        Event::listen(PaymentEvent::class, function (PaymentEvent $e) {
            $valor = number_format(((float) $e->payment->total_price) / 1000, 2, ',', '.');
            self::avisarDepois(
                "💰 *NOVA COMPRA*\n\n"
                . "👤 {$e->user->name}\n"
                . "📦 {$e->shopProduct->display}\n"
                . "💵 {$valor} {$e->payment->currency_code}"
            );
        });

        User::created(function (User $u) {
            if ($u->id === self::cofreId()) {
                return;
            }
            self::avisarDepois("👤 *CLIENTE NOVO* na DVCLhost\n\n{$u->name}\n{$u->email}");
        });
    }
}
FIMDVCL
php -l "$L/app/Providers/DvclServiceProvider.php" >/dev/null 2>&1 || { cp "$L/app/Providers/DvclServiceProvider.php.antes" "$L/app/Providers/DvclServiceProvider.php"; echo "Erro, voltei o antigo."; exit 1; }
cat > $T/acerto.php <<'FIMDVCL'
<?php
// DVCLhost: devolve pro cofre as moedas que sumiram (o total de todas as contas volta a ser 100.000.000)
require '/var/www/ctrlpanel/vendor/autoload.php';
$app = require '/var/www/ctrlpanel/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use Illuminate\Support\Facades\DB;
$total = 100000000 * 1000;
$cofre = (int) DB::table('users')->orderBy('id')->value('id');
$soma = (int) DB::table('users')->sum('credits');
$falta = $total - $soma;
if ($cofre && $falta > 0) {
    DB::table('users')->where('id', $cofre)->increment('credits', $falta);
    echo 'DEVOLVIDO=' . number_format($falta / 1000, 0, ',', '.') . "\n";
} else {
    echo "DEVOLVIDO=0\n";
}
FIMDVCL
R=$(cd $L && php $T/acerto.php 2>/dev/null | sed -n "s/^DEVOLVIDO=//p")
chown www-data:www-data "$L/app/Providers/DvclServiceProvider.php"; (cd $L && php artisan optimize:clear >/dev/null 2>&1); systemctl restart php8.3-fpm 2>/dev/null; rm -rf $T
echo -e "\033[1;32m[✔]\033[0m Cofre infinito ligado! O que você gasta nos seus servidores volta na hora."
echo "   Moedas que tinham sumido e voltaram pro seu cofre: ${R:-0}"
echo "   Cliente que apagar servidor recebe só os dias que não usou, menos 40% que fica com você."
