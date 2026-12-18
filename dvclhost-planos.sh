#!/usr/bin/env bash
# DVCLhost - tabela nova de DVCLcoins (R$ 19 a R$ 90), ofertas do dia e planos premium Rubi e Esmeralda
L=/var/www/ctrlpanel; T=/tmp/dvcl-planos; rm -rf $T; mkdir -p $T
[[ -d "$L/public" ]] || { echo "Loja da DVCLhost não encontrada nesta VPS."; exit 1; }
cat > $T/planos.php <<'FIMDVCL'
<?php
// DVCLhost - tabela nova de DVCLcoins, ofertas, e os planos premium Rubi (Bot Mega) e Esmeralda (Bot Max)
// Não apaga nada e não mexe nos servidores de ninguém: só liga/desliga pacotes e cria o que falta.
require '/var/www/ctrlpanel/vendor/autoload.php';
$app = require '/var/www/ctrlpanel/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use App\Models\ShopProduct;
use App\Models\Product;
use App\Enums\BillingPriority;

$fmt = fn ($n) => number_format($n, 0, ',', '.');
$credito = fn ($p) => strtolower((string) $p->type) === 'credits';
$ehOferta = fn ($p) => str_starts_with(mb_strtolower(trim($p->display)), 'oferta');
$ehPasse = fn ($p) => str_starts_with(mb_strtolower(trim($p->display)), 'servidor ');
$salva = function (string $disp, string $desc, int $qtd, float $preco, bool $ligado) {
    $p = ShopProduct::where('display', $disp)->first();
    if ($p) { $p->fill(['description' => $desc, 'quantity' => $qtd, 'price' => $preco, 'disabled' => !$ligado]); $p->save(); return 'atualizado'; }
    ShopProduct::create(['type' => 'Credits', 'display' => $disp, 'description' => $desc, 'quantity' => $qtd, 'currency_code' => 'BRL', 'price' => $preco, 'disabled' => !$ligado]);
    return 'criado';
};

// 1) pacotes normais: R$ 19 até R$ 90 (bônus só a partir do R$ 30). Os antigos ficam desligados (não apaga o histórico).
$pacotes = [
    ['2.000 DVCLcoins',          2000, 19.00],
    ['5.000 + 200 de bônus',     5200, 30.00],
    ['8.000 + 300 de bônus',     8300, 45.00],
    ['11.000 + 500 de bônus',   11500, 60.00],
    ['14.000 + 1.000 de bônus', 15000, 75.00],
    ['18.500 + 1.500 de bônus', 20000, 90.00],
];
$nomes = array_column($pacotes, 0);
foreach (ShopProduct::all() as $p) {
    if ($credito($p) && !$ehOferta($p) && !$ehPasse($p) && !in_array($p->display, $nomes, true) && !$p->disabled) { $p->disabled = true; $p->save(); }
}
foreach ($pacotes as [$d, $q, $pr]) $salva($d, $fmt($q) . ' DVCLcoins na sua conta', $q, $pr, true);
echo "OK pacotes\n";

// 2) ofertas: a mesma quantidade de cada pacote com uns 16% de desconto. A loja troca a oferta sozinha todo dia.
$ofertas = [
    ['Oferta Bronze',     2000, 16.00],
    ['Oferta Prata',      5200, 25.00],
    ['Oferta Ouro',       8300, 38.00],
    ['Oferta Diamante',  11500, 50.00],
    ['Oferta Rubi',      15000, 63.00],
    ['Oferta Esmeralda', 20000, 75.00],
];
$onomes = array_column($ofertas, 0);
foreach (ShopProduct::all() as $p) {
    if ($credito($p) && $ehOferta($p) && !in_array($p->display, $onomes, true) && !$p->disabled) { $p->disabled = true; $p->save(); }
}
foreach ($ofertas as $i => [$d, $q, $pr]) $salva($d, $fmt($q) . ' DVCLcoins na sua conta', $q, $pr, $i === 0);
echo "OK ofertas\n";

// 3) pagamento dos planos premium (Pix, 30 dias cada pagamento)
$salva('Servidor Rubi • Bot Mega (30 dias)', 'Libera o servidor Rubi (Bot Mega) por 30 dias', 0, 44.90, true);
$salva('Servidor Esmeralda • Bot Max (30 dias)', 'Libera o servidor Esmeralda (Bot Max) por 30 dias', 0, 59.90, true);
echo "OK passes\n";

// 4) planos de servidor novos (os antigos não mudam nada; só o Ultra ganha limite de 2 por pessoa pra criar novos)
$base = Product::where('name', 'Bot Ultra')->first() ?? Product::where('disabled', false)->orderByDesc('price')->first();
$novos = [
    ['Bot Mega', 'Servidor Rubi • 3GB RAM • 18GB disco • pago no Pix',      3072, 200, 18432, 2, 1],
    ['Bot Max',  'Servidor Esmeralda • 4GB RAM • 25GB disco • pago no Pix', 4096, 200, 25600, 3, 2],
];
foreach ($novos as [$nome, $desc, $ram, $cpu, $disco, $bk, $db]) {
    if (Product::where('name', $nome)->exists()) continue;
    $p = Product::create([
        'name' => $nome, 'description' => $desc, 'price' => 0, 'memory' => $ram, 'cpu' => $cpu, 'swap' => 0, 'disk' => $disco, 'io' => 500,
        'databases' => $db, 'backups' => $bk, 'allocations' => 0, 'serverlimit' => 0, 'oom_killer' => true, 'billing_period' => 'monthly',
        'minimum_credits' => null, 'default_billing_priority' => BillingPriority::MEDIUM, 'disabled' => false,
    ]);
    if ($base) { $p->eggs()->sync($base->eggs()->pluck('eggs.id')->all()); $p->nodes()->sync($base->nodes()->pluck('nodes.id')->all()); }
}
$ultra = Product::where('name', 'Bot Ultra')->first();
if ($ultra && (int) $ultra->serverlimit === 0) { $ultra->serverlimit = 2; $ultra->save(); }
echo "OK planos\n";
echo "PLANOS_OK\n";
FIMDVCL
R=$(cd $L && php $T/planos.php 2>&1); rm -rf $T
(cd "$L" && php artisan cache:clear >/dev/null 2>&1)
if echo "$R" | grep -q PLANOS_OK; then
  echo -e "\033[1;32m[✔]\033[0m Pronto! Pacotes de R\$ 19 a R\$ 90, ofertas do dia e os servidores Rubi e Esmeralda já estão na loja."
  echo "    Quem já tem servidor continua igual, com o mesmo preço."
else
  echo -e "\033[1;33m[!]\033[0m Não deu certo:"; echo "$R" | tail -5
fi
