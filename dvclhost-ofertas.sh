#!/usr/bin/env bash
# DVCLhost - ofertas com fogo na loja (pacotes com nome começando com "Oferta")
L=/var/www/ctrlpanel; T=/tmp/dvcl-ofertas; rm -rf $T; mkdir -p $T
[[ -d "$L/public" ]] || { echo "Loja da DVCLhost não encontrada nesta VPS."; exit 1; }
cat > $T/ofertas.php <<'FIMDVCL'
<?php
// DVCLhost - deixa as ofertas prontas na loja (só cria se ainda não existir nenhuma com o mesmo nome)
require '/var/www/ctrlpanel/vendor/autoload.php';
$app = require '/var/www/ctrlpanel/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();
use App\Models\ShopProduct;
$ofertas = [
    // nome (tem que começar com "Oferta"), quantidade, preço R$, ligada?
    ['Oferta Quente',     6000,  39.90, true],
    ['Oferta Relâmpago',  3000,  19.90, false],
    ['Oferta de Natal',   8000,  49.90, false],
    ['Oferta Mega',      15000,  84.90, false],
];
$novas = 0;
foreach ($ofertas as [$nome, $qtd, $preco, $ligada]) {
    if (ShopProduct::where('display', $nome)->exists()) continue;
    ShopProduct::create([
        'type' => 'Credits',
        'display' => $nome,
        'description' => number_format($qtd, 0, ',', '.') . ' DVCLcoins na sua conta',
        'quantity' => $qtd,
        'currency_code' => 'BRL',
        'price' => $preco,
        'disabled' => !$ligada,
    ]);
    $novas++;
}
echo "OFERTAS_OK $novas\n";
FIMDVCL
R=$(cd $L && php $T/ofertas.php 2>&1 | tail -1); rm -rf $T
(cd "$L" && php artisan cache:clear >/dev/null 2>&1)
if [[ "$R" == OFERTAS_OK* ]]; then
  echo -e "\033[1;32m[✔]\033[0m Ofertas prontas! A de 6.000 já está ligada; as outras ficam desligadas em Admin > Loja. ($R)"
else
  echo -e "\033[1;33m[!]\033[0m Não deu pra criar as ofertas: $R"
fi
