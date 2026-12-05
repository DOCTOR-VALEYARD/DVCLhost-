#!/usr/bin/env bash
# DVCLhost - Bot Pronto: Nagatoro, Mikasa e STYLE-v1 prontos + instalador novo (os arquivos sempre aparecem)
P=/var/www/pterodactyl; L=/var/www/ctrlpanel; T=/tmp/dvcl-bp; mkdir -p $T
[[ -d "$P" && -d "$L" ]] || { echo "DVCLhost não encontrada nesta VPS."; exit 1; }
cat > $T/instalar.sh <<'FIMDVCL'
#!/bin/bash
# DVCLhost - instalador: baixa o bot do GitHub (se tiver link) ou deixa pra subir o ZIP
export GIT_TERMINAL_PROMPT=0
mkdir -p /mnt/server && cd /mnt/server
command -v git >/dev/null 2>&1 || { apt-get update -y >/dev/null 2>&1; apt-get install -y git curl ca-certificates >/dev/null 2>&1; }

if [ -z "${GIT_ADDRESS}" ]; then
  echo "DVCLhost: sem link do GitHub. Suba o ZIP em Arquivos e clique em Extrair."
  exit 0
fi

LINK=${GIT_ADDRESS%/}; LINK=${LINK%.git}
DONO_REPO=$(echo "$LINK" | sed -E 's#^https?://github\.com/##')
URL="${LINK}.git"
if [ -n "${USERNAME}" ] && [ -n "${ACCESS_TOKEN}" ]; then
  URL="https://${USERNAME}:${ACCESS_TOKEN}@${LINK#https://}.git"
fi
RAMO=()
[ -n "${BRANCH}" ] && RAMO=(--single-branch --branch "${BRANCH}")
echo "DVCLhost: baixando ${LINK} ..."

baixar() {  # baixa numa pasta temporária: git (3 tentativas) e, se falhar, o pacote .tar.gz
  rm -rf /tmp/dvcl-bot
  for i in 1 2 3; do
    git clone -q "${RAMO[@]}" "$URL" /tmp/dvcl-bot 2>/tmp/dvcl-erro && return 0
    echo "DVCLhost: tentativa $i falhou: $(tail -n1 /tmp/dvcl-erro)"; sleep 3
  done
  if [ -z "${ACCESS_TOKEN}" ]; then
    mkdir -p /tmp/dvcl-bot && curl -fsSL "https://codeload.github.com/${DONO_REPO}/tar.gz/${BRANCH:-HEAD}" | tar -xz --strip-components=1 -C /tmp/dvcl-bot && \
      [ "$(ls -A /tmp/dvcl-bot)" ] && { echo "DVCLhost: baixado pelo pacote do GitHub (sem atualização automática)."; return 0; }
  fi
  return 1
}

if [ -d .git ]; then
  git config --global --add safe.directory /mnt/server 2>/dev/null
  git -c user.name=dvcl -c user.email=dvcl@local pull --rebase --autostash -q || echo "DVCLhost: não deu pra atualizar agora; mantive os arquivos."
elif baixar; then
  cp -a /tmp/dvcl-bot/. /mnt/server/   # junta com o que já tiver (sessões e dados ficam)
  rm -rf /tmp/dvcl-bot
else
  echo "DVCLhost: ERRO - não consegui baixar ${LINK}."
  echo "Confira se o repositório existe e é público (ou se o token está certo) e reinstale em Ajustes > Reinstalar."
  exit 1
fi

[ "$(ls -A /mnt/server)" ] || { echo "DVCLhost: ERRO - a pasta ficou vazia."; exit 1; }
echo "DVCLhost: arquivos baixados: $(ls /mnt/server | head -12 | tr '\n' ' ')"
echo "DVCLhost: instalação concluída."
FIMDVCL
cat > $T/ajuste.php <<'FIMDVCL'
<?php
// DVCLhost: instalador novo em todos os tipos + Nagatoro, Mikasa e STYLE no Bot Pronto (VPS que já existe)
require '/var/www/pterodactyl/vendor/autoload.php';
$app = require '/var/www/pterodactyl/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Pterodactyl\Models\Egg;
use Pterodactyl\Models\Nest;
use Pterodactyl\Models\Server;
use Illuminate\Support\Str;

$script = file_get_contents(getenv('DV_INSTALL'));
$velho = ['if [ -d .git ] && [ "{{AUTO_UPDATE}}" = "1" ]; then git pull; fi;', 'if [[ -d .git ]] && [[ "{{AUTO_UPDATE}}" == "1" ]]; then git pull; fi;'];
$novo  = ['if [ -d .git ] && [ "{{AUTO_UPDATE}}" = "1" ]; then git -c user.name=dvcl -c user.email=dvcl@local pull --rebase --autostash -q || echo "DVCLhost: sem atualizar agora"; fi;',
          'if [[ -d .git ]] && [[ "{{AUTO_UPDATE}}" == "1" ]]; then git -c user.name=dvcl -c user.email=dvcl@local pull --rebase --autostash -q || echo "DVCLhost: sem atualizar agora"; fi;'];

$nests = Nest::whereIn('name', ['🤖 Bot Pronto', '📦 Meu Próprio Bot', '✈️ Telegram e Discord', '🌐 Hospedar Site'])->pluck('id');
$n = 0; $s = 0;
foreach (Egg::whereIn('nest_id', $nests)->get() as $egg) {
    $antigo = $egg->startup;
    $egg->script_install = $script;
    $egg->startup = str_replace($velho, $novo, $egg->startup);
    $egg->save(); $n++;
    // servidores que já existem com o "ligar" antigo passam a usar o novo
    $s += Server::where('egg_id', $egg->id)->where('startup', $antigo)->update(['startup' => $egg->startup]);
}
echo "OK instalador novo em $n tipos ($s servidores atualizados)\n";

$bp = Nest::where('name', '🤖 Bot Pronto')->first();
if (!$bp) { echo "ERRO=sem categoria Bot Pronto\n"; exit(1); }
$link = fn (Egg $e) => rtrim(preg_replace('/\.git$/', '', (string) optional($e->variables()->where('env_variable', 'GIT_ADDRESS')->first())->default_value), '/');
$eggs = Egg::where('nest_id', $bp->id)->get();
$molde = $eggs->first(fn ($e) => str_contains(strtolower($link($e)), 'nagatoro')) ?? $eggs->first();
if (!$molde) { echo "ERRO=sem bot molde\n"; exit(1); }

$bots = [
    ['Nagatoro (WhatsApp)', 'https://github.com/DOCTOR-VALEYARD/nagatoro.js', 'nagatoro.js', 'Bot Nagatoro do DOCTOR VALEYARD: jogos, figurinhas, música e muito mais. Atualiza sozinho.'],
    ['Mikasa (WhatsApp)', 'https://github.com/DOCTOR-VALEYARD/mikasa-v7.js', 'mikasabot.js', 'Bot Mikasa do DOCTOR VALEYARD: menu completo, música, antitrava e proteção de grupo. Atualiza sozinho.'],
    ['STYLE-v1 (WhatsApp)', 'https://github.com/DOCTOR-VALEYARD/STYLE-v1', 'style-v1.js', 'Bot STYLE-v1 do DOCTOR VALEYARD, tema Doctor Who. Atualiza sozinho.'],
];
foreach ($bots as [$nome, $url, $arq, $desc]) {
    $egg = Egg::where('nest_id', $bp->id)->get()->first(fn ($e) => strcasecmp($link($e), $url) === 0);
    if (!$egg) {
        $egg = $molde->replicate(['uuid']);
        $egg->uuid = (string) Str::uuid();
        $egg->name = Egg::where('nest_id', $bp->id)->where('name', $nome)->exists() ? "$nome " . Str::random(3) : $nome;
        $egg->description = $desc;
        $egg->save();
        foreach ($molde->variables as $v) { $c = $v->replicate(); $c->egg_id = $egg->id; $c->save(); }
        echo "OK criado: $nome\n";
    } else {
        echo "OK já existia: {$egg->name}\n";
    }
    $egg->variables()->where('env_variable', 'GIT_ADDRESS')->update(['default_value' => $url, 'user_viewable' => false, 'user_editable' => false]);
    $egg->variables()->where('env_variable', 'BOT_JS_FILE')->update(['default_value' => $arq, 'user_editable' => false]);
    echo "EGG_ID={$egg->id}\n";
}
FIMDVCL
cat > $T/loja-bot.php <<'FIMDVCL'
<?php
// Leva os Bots Prontos do painel pra loja: puxa os eggs e liga o bot novo em todos os planos
require '/var/www/ctrlpanel/vendor/autoload.php';
$app = require '/var/www/ctrlpanel/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use App\Models\Product;
use App\Models\Pterodactyl\Egg;
use Illuminate\Support\Facades\DB;

$id = (int) getenv('DV_ID');
if (getenv('DV_ACAO') === 'remover') {
    DB::table('egg_product')->where('egg_id', $id)->delete();
    Egg::where('id', $id)->delete();
    echo "LOJA_OK\n";
    exit;
}

Egg::syncEggs();
if (!Egg::where('id', $id)->exists()) { echo "ERRO=A loja não achou o bot novo\n"; exit(1); }
foreach (Product::all() as $prod) {
    $prod->eggs()->syncWithoutDetaching([$id]);
}
echo "LOJA_OK\n";
FIMDVCL
echo "[•] Arrumando o instalador e colocando os bots no Bot Pronto..."
SAIDA=$(cd $P && DV_INSTALL=$T/instalar.sh php $T/ajuste.php 2>&1)
echo "$SAIDA" | grep -v '^EGG_ID=' | sed 's/^/   /'
grep -q '^ERRO=' <<<"$SAIDA" && { echo "Parei por causa do erro acima."; rm -rf $T; exit 1; }
echo "[•] Colocando os bots na loja (todos os planos)..."
for ID in $(sed -n 's/^EGG_ID=//p' <<<"$SAIDA"); do (cd $L && DV_ACAO=adicionar DV_ID=$ID php $T/loja-bot.php >/dev/null 2>&1); done
(cd $P && php artisan config:clear >/dev/null 2>&1)
(cd $L && php artisan cache:clear >/dev/null 2>&1); chown -R www-data:www-data $L/storage 2>/dev/null
mkdir -p /root/dvclhost-kit/eggs && cp $T/instalar.sh /root/dvclhost-kit/eggs/instalar.sh
mkdir -p /root/dvclhost-kit/php && cat > /root/dvclhost-kit/php/bot-pronto.php <<'FIMDVCL'
<?php
// Bots da aba "Bot Pronto" no Pterodactyl: listar, adicionar (pelo link do GitHub) e remover
require '/var/www/pterodactyl/vendor/autoload.php';
$app = require '/var/www/pterodactyl/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Pterodactyl\Models\Egg;
use Pterodactyl\Models\Nest;

$e = fn ($k) => trim((string) getenv($k));
$nest = Nest::where('name', '🤖 Bot Pronto')->first();
if (!$nest) { echo "ERRO=A categoria Bot Pronto não existe\n"; exit(1); }

switch ($e('DV_ACAO')) {
    case 'listar':
        foreach (Egg::where('nest_id', $nest->id)->orderBy('id')->get() as $egg) {
            $link = optional($egg->variables()->where('env_variable', 'GIT_ADDRESS')->first())->default_value;
            echo "BOT={$egg->id}|{$egg->name}|{$egg->servers()->count()}|{$link}\n";
        }
        break;

    case 'adicionar':
        $nome = $e('DV_NOME');
        if ($nome === '' || $e('DV_LINK') === '') { echo "ERRO=Nome e link são obrigatórios\n"; exit(1); }
        if (Egg::where('nest_id', $nest->id)->where('name', $nome)->exists()) {
            echo "ERRO=Já existe um bot com esse nome\n"; exit(1);
        }
        // usa o bot do Nagatoro como molde (mesmo jeito de instalar e ligar)
        $bundle = json_decode(file_get_contents('/root/dvclhost-kit/eggs/dvcl-eggs.json'), true, 512, JSON_THROW_ON_ERROR);
        $molde = $bundle['nests'][0]['eggs'][0];
        // instalador novo (baixa com repetição e avisa se der erro) e atualização que não trava
        $inst = '/root/dvclhost-kit/eggs/instalar.sh';
        if (is_file($inst)) { $molde['scripts']['installation']['script'] = file_get_contents($inst); }
        $molde['startup'] = str_replace('if [ -d .git ] && [ "{{AUTO_UPDATE}}" = "1" ]; then git pull; fi;',
            'if [ -d .git ] && [ "{{AUTO_UPDATE}}" = "1" ]; then git -c user.name=dvcl -c user.email=dvcl@local pull --rebase --autostash -q || echo "DVCLhost: sem atualizar agora"; fi;', $molde['startup']);
        $molde['name'] = $nome;
        $molde['description'] = $e('DV_DESC') !== '' ? $e('DV_DESC') : "Bot $nome. Atualiza sozinho.";
        $molde['exported_at'] = date('c');
        $valores = [
            'GIT_ADDRESS'  => $e('DV_LINK'),
            'BOT_JS_FILE'  => $e('DV_ARQUIVO'),
            'BRANCH'       => $e('DV_BRANCH'),
            'USERNAME'     => $e('DV_USUARIO'),
            'ACCESS_TOKEN' => $e('DV_TOKEN'),
        ];
        foreach ($molde['variables'] as &$v) {
            if (array_key_exists($v['env_variable'], $valores)) {
                $v['default_value'] = $valores[$v['env_variable']];
                // o cliente não vê nem troca o link, a branch, o arquivo nem o token
                $v['user_viewable'] = $v['env_variable'] === 'BOT_JS_FILE';
                $v['user_editable'] = false;
            }
        }
        unset($v);
        $tmp = '/tmp/dvcl-bot-' . time() . '.json';
        file_put_contents($tmp, json_encode($molde, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES));
        $arq = new \Illuminate\Http\UploadedFile($tmp, basename($tmp), 'application/json', null, true);
        $egg = app(\Pterodactyl\Services\Eggs\Sharing\EggImporterService::class)->handle($arq, $nest->id);
        @unlink($tmp);
        echo "EGG_ID={$egg->id}\n";
        break;

    case 'remover':
        $egg = Egg::where('nest_id', $nest->id)->where('id', (int) $e('DV_ID'))->first();
        if (!$egg) { echo "ERRO=Esse número não é de um Bot Pronto\n"; exit(1); }
        $n = $egg->servers()->count();
        if ($n > 0) { echo "ERRO=Esse bot tem $n servidor(es) de cliente. Apague os servidores antes\n"; exit(1); }
        app(\Pterodactyl\Services\Eggs\EggDeletionService::class)->handle($egg->id);
        echo "REMOVIDO={$egg->id}\n";
        break;

    default:
        echo "ERRO=Ação inválida\n"; exit(1);
}
FIMDVCL
rm -rf $T
echo -e "\033[1;32m[✔]\033[0m Bot Pronto com Nagatoro, Mikasa e STYLE-v1! Já aparecem em Servidores → Criar → Bot Pronto."
echo "   Servidor de Bot Pronto que ficou sem arquivos: no painel, Ajustes → Reinstalar."
