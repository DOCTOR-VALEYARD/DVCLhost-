#!/usr/bin/env bash
# DVCLhost - página "Bots Prontos" na loja: o dono adiciona bots pelo link, separa Meus bots / Parceiros, sem limite
L=/var/www/ctrlpanel; T=/tmp/dvcl-bots; rm -rf $T; mkdir -p $T
[[ -d "$L/app" ]] || { echo "Loja da DVCLhost não encontrada nesta VPS."; exit 1; }
[[ -f /root/dvclhost-kit/php/bot-pronto.php ]] || { echo "Kit da DVCLhost não encontrado em /root/dvclhost-kit. Rode o dvclhost-botpronto.sh antes."; exit 1; }
cat > $T/dvcl-botpronto <<'FIMDVCL'
#!/bin/bash
# DVCLhost - Bots Prontos pela loja (o painel de admin chama isso com sudo)
# uso: dvcl-botpronto listar | adicionar BASE64_JSON | remover ID
KIT=/root/dvclhost-kit
ptero() { (cd /var/www/pterodactyl && php "$KIT/php/bot-pronto.php" 2>/dev/null); }
loja()  { (cd /var/www/ctrlpanel && php "$KIT/php/loja-bot.php" 2>/dev/null); }
limpar() { (cd /var/www/ctrlpanel && php artisan cache:clear >/dev/null 2>&1); chown -R www-data:www-data /var/www/ctrlpanel/storage /var/www/ctrlpanel/bootstrap/cache /var/www/pterodactyl/storage /var/www/pterodactyl/bootstrap/cache 2>/dev/null; }
[ -f "$KIT/php/bot-pronto.php" ] || { echo "ERRO=Kit da DVCLhost não encontrado na VPS"; exit 1; }

case "$1" in
  listar)
    DV_ACAO=listar ptero ;;
  adicionar)
    [[ "$2" =~ ^[A-Za-z0-9+/=]+$ ]] || { echo "ERRO=Dados inválidos"; exit 1; }
    eval "$(php -r '
      $j = json_decode(base64_decode($argv[1]), true) ?: [];
      foreach (["NOME"=>"nome","DESC"=>"desc","LINK"=>"link","ARQUIVO"=>"arquivo","BRANCH"=>"branch","USUARIO"=>"usuario","TOKEN"=>"token"] as $k => $c)
        echo "export DV_$k=" . escapeshellarg(trim((string) ($j[$c] ?? ""))) . "\n";' "$2")"
    DV_LINK=${DV_LINK%/}; DV_LINK=${DV_LINK%.git}; export DV_LINK
    [[ -n "$DV_NOME" ]] || { echo "ERRO=Coloque o nome do bot"; exit 1; }
    if [[ "$DV_LINK" =~ ^https?://[A-Za-z0-9.-]+(:[0-9]+)?/dvcl-zips/[a-f0-9]{32}\.zip$ ]]; then
      export DV_USUARIO= DV_TOKEN= DV_BRANCH=   # bot enviado em .zip pelo dono
    else
      [[ "$DV_LINK" =~ ^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]] || { echo "ERRO=Link inválido. Use https://github.com/DONO/REPOSITORIO"; exit 1; }
      T="$DV_LINK.git"; [[ -n "$DV_USUARIO" && -n "$DV_TOKEN" ]] && T="https://${DV_USUARIO}:${DV_TOKEN}@${DV_LINK#https://}.git"
      GIT_TERMINAL_PROMPT=0 timeout 30 git ls-remote "$T" >/dev/null 2>&1 || { echo "ERRO=Não deu pra abrir esse repositório. Confira o link (e o token, se for privado)"; exit 1; }
    fi
    S=$(DV_ACAO=adicionar ptero); ID=$(sed -n 's/^EGG_ID=//p' <<<"$S")
    [[ -n "$ID" ]] || { echo "ERRO=$(sed -n 's/^ERRO=//p' <<<"$S")"; exit 1; }
    DV_ACAO=adicionar DV_ID="$ID" loja | grep -q LOJA_OK || { echo "ERRO=O bot foi criado no painel (#$ID), mas a loja não puxou. Toque em Atualizar a loja"; exit 1; }
    limpar; echo "EGG_ID=$ID" ;;
  remover)
    [[ "$2" =~ ^[0-9]+$ ]] || { echo "ERRO=Número inválido"; exit 1; }
    S=$(DV_ACAO=remover DV_ID="$2" ptero)
    grep -q '^REMOVIDO=' <<<"$S" || { echo "ERRO=$(sed -n 's/^ERRO=//p' <<<"$S")"; exit 1; }
    DV_ACAO=remover DV_ID="$2" loja >/dev/null; limpar; echo "REMOVIDO=$2" ;;
  sincronizar)
    for id in $(DV_ACAO=listar ptero | sed -n 's/^BOT=\([0-9]*\)|.*/\1/p'); do DV_ACAO=adicionar DV_ID="$id" loja >/dev/null; done
    limpar; echo "SINC_OK" ;;
  *) echo "ERRO=Ação inválida"; exit 1 ;;
esac
FIMDVCL
cat > $T/DvclBotsController.php <<'FIMDVCL'
<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

/**
 * DVCLhost — Bots Prontos pela loja: o dono adiciona bots pelo link do GitHub,
 * separa entre "Meus bots" e "Bots de parceiros" e tira quando quiser. Sem limite de bots.
 */
class DvclBotsController extends Controller
{
    public const ARQ = 'app/dvcl-bots.json';

    private function soDono(): void
    {
        $u = Auth::user();
        $dono = (int) User::query()->orderBy('id')->value('id');
        abort_unless($u && ($u->hasRole('Admin') || (int) $u->id === $dono), 403);
    }

    private function rodar(array $args): string
    {
        $cmd = 'sudo -n /usr/local/bin/dvcl-botpronto ' . implode(' ', array_map('escapeshellarg', $args)) . ' 2>&1';
        return (string) shell_exec($cmd);
    }

    public static function categorias(): array
    {
        $f = storage_path(self::ARQ);
        $j = is_file($f) ? json_decode((string) file_get_contents($f), true) : null;
        return is_array($j) ? $j : [];
    }

    private function salvarCategorias(array $c): void
    {
        file_put_contents(storage_path(self::ARQ), json_encode($c, JSON_UNESCAPED_UNICODE | JSON_PRETTY_PRINT));
    }

    public function index()
    {
        $this->soDono();
        $saida = $this->rodar(['listar']);
        $cats = self::categorias();
        $bots = [];
        foreach (preg_split('/\R/', $saida) as $l) {
            if (!str_starts_with($l, 'BOT=')) continue;
            [$id, $nome, $qtd, $link] = array_pad(explode('|', substr($l, 4), 4), 4, '');
            $c = $cats[$id] ?? [];
            $bots[] = [
                'id' => (int) $id, 'nome' => $nome, 'clientes' => (int) $qtd, 'link' => $link,
                'categoria' => ($c['categoria'] ?? 'meus') === 'parceiros' ? 'parceiros' : 'meus',
                'autor' => $c['autor'] ?? '',
            ];
        }
        $erroLista = !str_contains($saida, 'BOT=') && str_contains($saida, 'ERRO=') ? trim(preg_replace('/^.*ERRO=/s', '', $saida)) : null;
        if (!str_contains($saida, 'BOT=') && !str_contains($saida, 'ERRO=') && trim($saida) !== '') {
            $erroLista = 'O painel não respondeu. Rode o comando dvclhost-bots na VPS de novo.';
        }
        return view('admin.dvclbots.index', compact('bots', 'erroLista'));
    }

    public function store(Request $r)
    {
        $this->soDono();
        $d = $r->validate([
            'link' => ['required_without:zip', 'nullable', 'string', 'max:200', 'regex:#^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(\.git)?/?$#'],
            'zip' => 'required_without:link|nullable|file|mimes:zip|max:204800',
            'nome' => 'required|string|max:60',
            'categoria' => 'required|in:meus,parceiros',
            'autor' => 'nullable|string|max:40',
            'desc' => 'nullable|string|max:160',
            'arquivo' => 'nullable|string|max:80',
            'branch' => 'nullable|string|max:60',
            'usuario' => 'nullable|string|max:60',
            'token' => 'nullable|string|max:200',
        ], [
            'link.regex' => 'O link precisa ser assim: https://github.com/DONO/REPOSITORIO',
            'link.required_without' => 'Cole o link do GitHub do bot ou escolha o arquivo .zip.',
            'zip.required_without' => 'Cole o link do GitHub do bot ou escolha o arquivo .zip.',
            'zip.mimes' => 'O arquivo precisa ser .zip.',
            'zip.max' => 'O .zip pode ter até 200 MB.',
            'zip.uploaded' => 'O .zip não subiu (muito grande ou a conexão caiu). Tente de novo.',
            'nome.required' => 'Dê um nome pro bot.',
        ]);
        $limpa = fn ($s) => trim(str_replace(['|', "\n", "\r"], ' ', (string) $s));
        $zipCaminho = null;
        if ($r->hasFile('zip')) {
            // guarda o .zip num endereço que ninguém adivinha; o painel baixa ele na hora de instalar o bot
            @mkdir(public_path('dvcl-zips'), 0755, true);
            $zipNome = bin2hex(random_bytes(16)) . '.zip';
            $r->file('zip')->move(public_path('dvcl-zips'), $zipNome);
            $zipCaminho = public_path('dvcl-zips/' . $zipNome);
            $d['link'] = rtrim((string) config('app.url'), '/') . '/dvcl-zips/' . $zipNome;
            $d['branch'] = ''; $d['usuario'] = ''; $d['token'] = '';
        }
        $dados = [
            'nome' => $limpa($d['nome']), 'desc' => $limpa($d['desc'] ?? ''), 'link' => $limpa($d['link']),
            'arquivo' => $limpa($d['arquivo'] ?? ''), 'branch' => $limpa($d['branch'] ?? ''),
            'usuario' => $limpa($d['usuario'] ?? ''), 'token' => $limpa($d['token'] ?? ''),
        ];
        $saida = $this->rodar(['adicionar', base64_encode(json_encode($dados, JSON_UNESCAPED_UNICODE))]);
        if (!preg_match('/EGG_ID=(\d+)/', $saida, $m)) {
            $erro = preg_match('/ERRO=(.*)/', $saida, $e) ? trim($e[1]) : 'Não deu certo. Confira se rodou o comando dvclhost-bots na VPS.';
            if ($zipCaminho) @unlink($zipCaminho);
            return back()->withInput($r->except('token', 'zip'))->with('dvbErro', $erro);
        }
        $cats = self::categorias();
        $cats[$m[1]] = ['categoria' => $d['categoria'], 'autor' => $d['categoria'] === 'parceiros' ? $limpa($d['autor'] ?? '') : ''];
        $this->salvarCategorias($cats);
        return redirect()->route('admin.dvclbots.index')->with('dvbOk', "{$dados['nome']} já está no Bot Pronto pros clientes!");
    }

    public function categoria(Request $r, int $id)
    {
        $this->soDono();
        $d = $r->validate(['categoria' => 'required|in:meus,parceiros', 'autor' => 'nullable|string|max:40']);
        $cats = self::categorias();
        $cats[$id] = ['categoria' => $d['categoria'], 'autor' => $d['categoria'] === 'parceiros' ? trim((string) ($d['autor'] ?? '')) : ''];
        $this->salvarCategorias($cats);
        return back()->with('dvbOk', 'Categoria trocada.');
    }

    public function destroy(int $id)
    {
        $this->soDono();
        $saida = $this->rodar(['remover', (string) $id]);
        if (!str_contains($saida, 'REMOVIDO=')) {
            $erro = preg_match('/ERRO=(.*)/', $saida, $e) ? trim($e[1]) : 'Não deu pra tirar o bot.';
            return back()->with('dvbErro', $erro);
        }
        $cats = self::categorias(); unset($cats[$id]); $this->salvarCategorias($cats);
        return back()->with('dvbOk', 'Bot tirado do Bot Pronto.');
    }

    public function sincronizar()
    {
        $this->soDono();
        $saida = $this->rodar(['sincronizar']);
        return back()->with(str_contains($saida, 'SINC_OK') ? 'dvbOk' : 'dvbErro', str_contains($saida, 'SINC_OK') ? 'Loja atualizada com todos os bots.' : 'Não deu pra atualizar a loja.');
    }
}
FIMDVCL
cat > $T/rotas.php <<'FIMDVCL'
<?php
// DVCLhost — Bots Prontos pela loja (só o dono)
use App\Http\Controllers\Admin\DvclBotsController;
use Illuminate\Support\Facades\Route;

Route::middleware(['auth', 'checkSuspended'])->prefix('admin/bots-prontos')->name('admin.dvclbots.')->group(function () {
    Route::get('/', [DvclBotsController::class, 'index'])->name('index');
    Route::post('/', [DvclBotsController::class, 'store'])->name('store');
    Route::post('/sincronizar', [DvclBotsController::class, 'sincronizar'])->name('sincronizar');
    Route::post('/{id}/categoria', [DvclBotsController::class, 'categoria'])->whereNumber('id')->name('categoria');
    Route::delete('/{id}', [DvclBotsController::class, 'destroy'])->whereNumber('id')->name('destroy');
});
FIMDVCL
cat > $T/index.blade.php <<'FIMDVCL'
@extends('layouts.main')

@section('content')
@php
    $dvGrupos = [
        'meus' => ['titulo' => 'Meus bots', 'sub' => 'Bots do DOCTOR VALEYARD', 'cor' => '#c084fc'],
        'parceiros' => ['titulo' => 'Bots de parceiros', 'sub' => 'Bots de quem tem parceria com a DVCLhost', 'cor' => '#38bdf8'],
    ];
    $dvTodos = collect($bots);
    $dvCores = [['roxo', '#a855f7'], ['verm', '#ef4444'], ['azul', '#3b82f6'], ['verde', '#22c55e']];
    // volta direto pra tela de adicionar quando o envio deu erro
    $dvAbrirForm = $errors->any() || session('dvbErro') || old('nome');
    $dvSvgGh = '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2a10 10 0 0 0-3.2 19.5c.5.1.7-.2.7-.5v-1.7c-2.8.6-3.4-1.3-3.4-1.3-.5-1.2-1.1-1.5-1.1-1.5-.9-.6.1-.6.1-.6 1 .1 1.5 1 1.5 1 .9 1.5 2.4 1.1 3 .8.1-.6.3-1.1.6-1.3-2.2-.3-4.6-1.1-4.6-5 0-1.1.4-2 1-2.7-.1-.3-.4-1.3.1-2.7 0 0 .8-.3 2.8 1a9.7 9.7 0 0 1 5 0c1.9-1.3 2.8-1 2.8-1 .5 1.4.2 2.4.1 2.7.6.7 1 1.6 1 2.7 0 3.9-2.4 4.7-4.6 5 .4.3.7.9.7 1.9V21c0 .3.2.6.7.5A10 10 0 0 0 12 2z"/></svg>';
    $dvSvgZip = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 3H6a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V9z"/><path d="M14 3v6h6M10 6h1M10 9h1M10 12h1M10 15h2v3h-2z"/></svg>';
    $dvSvgUs = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="8" r="3.5"/><path d="M2.5 20c.8-3.5 3.4-5.5 6.5-5.5s5.7 2 6.5 5.5M17 11a3 3 0 0 0 0-6M21.5 20c-.5-2.4-1.8-4-3.5-4.8"/></svg>';
    $dvSvgCr = '<svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 8l4.5 3.5L12 5l4.5 6.5L21 8l-1.8 10H4.8z"/></svg>';
    $dvSvgUp = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 16V4M6 10l6-6 6 6"/><path d="M4 16v3a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-3"/></svg>';
    $dvSvgArq = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M13 3H7a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h10a2 2 0 0 0 2-2V9z"/><path d="M13 3v6h6"/></svg>';
    $dvSvgOk = '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.8" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7"/></svg>';
@endphp
<style>
    .dvb, .dvb * { box-sizing: border-box; }
    .dvb { --l: #e9d5ff; --l2: #b9a6dd; }
    .dvb-wrap { max-width: 560px; }
    .dvb svg { flex: none; }
    .dvb-aviso { margin-bottom: 12px; padding: 12px 14px; border-radius: 14px; font-size: .85rem; font-weight: 700; }
    .dvb-aviso.ok { color: #bbf7d0; background: rgba(34, 197, 94, .12); border: 1px solid rgba(74, 222, 128, .45); }
    .dvb-aviso.erro { color: #fecaca; background: rgba(239, 68, 68, .12); border: 1px solid rgba(248, 113, 113, .45); }
    .dvb-tela[hidden] { display: none !important; }
    /* topo no modelo do Painel */
    .dvbh { position: relative; display: flex; align-items: center; gap: 12px; min-height: 86px; padding: 12px 14px; margin: 4px 0 12px; border-radius: 18px; overflow: hidden;
        background: radial-gradient(circle at 85% 40%, #4c1d95 0, transparent 60%), #0d0416; border: 1px solid rgba(168, 85, 247, .45); }
    .dvbh-ca { position: absolute; right: -40px; top: 0; height: 100%; opacity: .8; pointer-events: none; -webkit-mask-image: linear-gradient(90deg, transparent, #000 45%); mask-image: linear-gradient(90deg, transparent, #000 45%); }
    .dvbh-ic { position: relative; flex: none; width: 56px; height: 60px; object-fit: contain; filter: drop-shadow(0 0 12px rgba(168, 85, 247, .85)); }
    .dvbh-tx { position: relative; min-width: 0; }
    .dvbh-tx h1 { margin: 0; font-size: 23px; font-weight: 900; color: #fff; line-height: 1.05; text-shadow: 0 2px 10px #000; }
    .dvbh-tx small { display: block; margin-top: 4px; font-size: 12px; color: #e5e7eb; text-shadow: 0 1px 6px #000; }
    /* botões do topo */
    .dvb-nav { display: flex; align-items: center; justify-content: space-between; gap: 8px; margin-bottom: 12px; }
    .dvb-nb { display: inline-flex; align-items: center; justify-content: center; gap: 7px; height: 42px; padding: 0 14px; border-radius: 13px; font-size: 13px; font-weight: 900; color: #fff !important; cursor: pointer;
        background: rgba(124, 58, 237, .22); border: 1px solid rgba(192, 132, 252, .5); text-decoration: none !important; }
    .dvb-nb svg { width: 16px; height: 16px; }
    .dvb-nb em { font-style: normal; opacity: .7; }
    .dvb-nb.p { width: 100%; height: 48px; font-size: 14.5px; border: 0; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 8px 22px rgba(168, 85, 247, .45); }
    /* abas */
    .dvb-abas { display: inline-flex; gap: 4px; padding: 4px; margin-bottom: 12px; border-radius: 13px; background: rgba(0, 0, 0, .45); border: 1px solid rgba(192, 132, 252, .22); }
    .dvb-aba { display: inline-flex; align-items: center; gap: 6px; padding: 7px 12px; border: 0; border-radius: 10px; font-size: 12.5px; font-weight: 800; color: #b9a6dd; background: none; cursor: pointer; white-space: nowrap; }
    .dvb-aba em { font-style: normal; font-size: 11px; padding: 0 6px; border-radius: 99px; background: rgba(255, 255, 255, .12); }
    .dvb-aba.on { color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 4px 12px rgba(168, 85, 247, .45); }
    .dvb-aba svg { width: 14px; height: 14px; }
    /* cartões dos bots */
    .dvb-grade { display: grid; grid-template-columns: 1fr 1fr; gap: 9px; margin-top: 12px; }
    .dvb-grade[hidden] { display: none; }
    @media (min-width: 768px) { .dvb-grade { grid-template-columns: repeat(3, 1fr); } }
    .dvb-c { position: relative; min-height: 116px; padding: 12px 10px 44px 12px; border-radius: 16px; background: linear-gradient(135deg, rgba(18, 8, 36, .95) 40%, color-mix(in srgb, var(--c) 26%, #0b0418));
        border: 1px solid color-mix(in srgb, var(--c) 55%, transparent); }
    .dvb-c > b { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; padding-right: 50px; font-size: 13.5px; font-weight: 900; line-height: 1.2; color: #fff; }
    .dvb-c .por { display: block; padding-right: 50px; margin-top: 2px; font-size: 10.5px; color: var(--l2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvb-c > img { position: absolute; right: 6px; top: 10px; height: 50px; width: auto; filter: drop-shadow(0 0 9px var(--c)); pointer-events: none; }
    .dvb-mt { position: absolute; left: 12px; right: 42px; bottom: 10px; display: flex; flex-wrap: wrap; gap: 4px; }
    .dvb-mt span { display: inline-flex; align-items: center; gap: 4px; padding: 2px 7px; border-radius: 99px; font-size: 10.5px; font-weight: 800; color: #d6c9f0; background: rgba(255, 255, 255, .07); }
    .dvb-mt span.g { color: #86efac; background: rgba(34, 197, 94, .13); }
    .dvb-mt svg { width: 11px; height: 11px; }
    .dvb-menu { position: absolute; right: 8px; bottom: 8px; z-index: 3; }
    .dvb-menu > summary { width: 28px; height: 28px; border-radius: 9px; display: grid; place-items: center; list-style: none; cursor: pointer; color: #fff; background: rgba(0, 0, 0, .45); border: 1px solid rgba(255, 255, 255, .15); }
    .dvb-menu > summary::-webkit-details-marker { display: none; }
    .dvb-menu > summary svg { width: 14px; height: 14px; }
    .dvb-menu-cx { position: absolute; right: 0; bottom: 34px; width: 168px; padding: 5px; border-radius: 14px; background: #160a2a; border: 1px solid rgba(192, 132, 252, .45); box-shadow: 0 14px 30px rgba(0, 0, 0, .6); }
    .dvb-menu-cx form { margin: 0; }
    .dvb-menu-cx button { display: flex; align-items: center; gap: 7px; width: 100%; padding: 8px; border: 0; border-radius: 10px; font-size: 12px; font-weight: 800; line-height: 1.2; color: #fff; background: none; cursor: pointer; text-align: left; }
    .dvb-menu-cx button:hover { background: rgba(168, 85, 247, .2); }
    .dvb-menu-cx button.x { color: #fecaca; } .dvb-menu-cx button.x:hover { background: rgba(239, 68, 68, .18); }
    .dvb-menu-cx svg { width: 15px; height: 15px; }
    .dvb-vazio { grid-column: 1 / -1; padding: 22px 16px; text-align: center; font-size: .8rem; color: var(--l2); border: 1.5px dashed rgba(192, 132, 252, .3); border-radius: 16px; }
    .dvb-sinc { display: flex; align-items: center; justify-content: center; gap: 6px; margin: 14px auto 0; background: none; border: 0; font-size: .75rem; font-weight: 700; color: var(--l2); cursor: pointer; }
    .dvb-sinc svg { width: 13px; height: 13px; }
    /* formulário */
    .dvb-card { border-radius: 20px; padding: 14px; margin-bottom: 14px; background: rgba(16, 7, 30, .9); border: 1px solid rgba(192, 132, 252, .28); box-shadow: 0 12px 30px rgba(0, 0, 0, .4); }
    .dvb-sec { display: flex; align-items: center; gap: 8px; margin: 2px 0 9px; font-size: 11px; font-weight: 900; letter-spacing: 1.1px; color: #c4b5fd; text-transform: uppercase; }
    .dvb-sec u { text-decoration: none; width: 20px; height: 20px; border-radius: 7px; display: grid; place-items: center; font-size: 10.5px; color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); }
    .dvb-sec i { flex: 1; height: 1px; background: linear-gradient(90deg, rgba(192, 132, 252, .35), transparent); }
    .dvb-or { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-bottom: 14px; }
    .dvb-or label { position: relative; display: flex; align-items: center; gap: 9px; margin: 0; padding: 11px; border-radius: 14px; cursor: pointer; background: rgba(0, 0, 0, .4); border: 1.5px solid rgba(192, 132, 252, .22); }
    .dvb-or input { position: absolute; opacity: 0; pointer-events: none; }
    .dvb-or .ic { width: 36px; height: 36px; border-radius: 11px; display: grid; place-items: center; background: rgba(168, 85, 247, .16); color: #c084fc; }
    .dvb-or .ic svg { width: 20px; height: 20px; }
    .dvb-or b { display: block; font-size: 13px; color: #fff; } .dvb-or small { font-size: 10.5px; color: #9f8cc4; }
    .dvb-or label:has(input:checked) { border-color: #e879f9; background: linear-gradient(135deg, rgba(124, 58, 237, .42), rgba(192, 38, 211, .16)); box-shadow: 0 0 16px rgba(232, 121, 249, .25); }
    .dvb-or label:has(input:checked) .ic { background: linear-gradient(135deg, #7c3aed, #c026d3); color: #fff; }
    .dvb-f { margin-bottom: 12px; }
    .dvb-f > label { display: flex; justify-content: space-between; margin: 0 2px 5px; font-size: 11.5px; font-weight: 800; color: var(--l); }
    .dvb-f > label small { font-weight: 600; color: #9f8cc4; }
    .dvb-in { display: flex; align-items: center; gap: 9px; min-height: 46px; padding: 0 6px 0 12px; border-radius: 13px; background: rgba(0, 0, 0, .5); border: 1.5px solid rgba(192, 132, 252, .26); transition: border-color .2s, box-shadow .2s; }
    .dvb-in:focus-within { border-color: #a855f7; box-shadow: 0 0 0 3px rgba(168, 85, 247, .16); }
    .dvb-in > svg { width: 16px; height: 16px; color: #c084fc; }
    .dvb-in input { flex: 1; min-width: 0; height: 44px; padding: 0; border: 0; outline: none; background: none; font-size: 14px; color: #fff; }
    .dvb-in input::placeholder { color: #7c6a9c; }
    .dvb-cola { display: inline-flex; align-items: center; gap: 5px; height: 34px; padding: 0 11px; border: 0; border-radius: 10px; font-size: 12px; font-weight: 900; color: #fff; cursor: pointer; background: linear-gradient(135deg, #7c3aed, #c026d3); }
    .dvb-cola svg { width: 14px; height: 14px; }
    .dvb-achei { display: none; align-items: center; gap: 6px; margin: 6px 2px 0; font-size: 11.5px; font-weight: 800; color: #86efac; }
    .dvb-achei.on { display: flex; } .dvb-achei.ruim { color: #fcd34d; }
    .dvb-achei svg { width: 14px; height: 14px; }
    .dvb-lst { display: grid; grid-template-columns: 1fr 1fr; gap: 4px; padding: 4px; margin-bottom: 12px; border-radius: 13px; background: rgba(0, 0, 0, .45); border: 1px solid rgba(192, 132, 252, .22); }
    .dvb-lst label { position: relative; display: flex; align-items: center; justify-content: center; gap: 6px; height: 38px; margin: 0; border-radius: 10px; cursor: pointer; font-size: 12.5px; font-weight: 800; color: #b9a6dd; }
    .dvb-lst input { position: absolute; opacity: 0; pointer-events: none; }
    .dvb-lst svg { width: 14px; height: 14px; }
    .dvb-lst label:has(input:checked) { color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); }
    .dvb-pv { display: flex; align-items: center; gap: 12px; padding: 10px; margin-bottom: 12px; border-radius: 16px; background: rgba(0, 0, 0, .3); border: 1px dashed rgba(192, 132, 252, .38); }
    .dvb-pv .dvb-c { flex: 0 0 172px; }
    .dvb-pv p { margin: 0; font-size: 11.5px; color: var(--l2); line-height: 1.4; } .dvb-pv p b { display: block; margin-bottom: 2px; font-size: 12px; color: #fff; }
    .dvb-adv { margin-bottom: 14px; border-radius: 14px; background: rgba(0, 0, 0, .35); border: 1px solid rgba(192, 132, 252, .18); }
    .dvb-adv summary { display: flex; align-items: center; gap: 8px; padding: 11px 12px; list-style: none; cursor: pointer; font-size: 12.5px; font-weight: 800; color: var(--l); }
    .dvb-adv summary::-webkit-details-marker { display: none; }
    .dvb-adv summary svg { width: 16px; height: 16px; color: #c084fc; }
    .dvb-adv summary em { margin-left: auto; font-style: normal; font-size: 11px; color: #9f8cc4; }
    .dvb-adv[open] summary em::before { content: "fechar ˄"; } .dvb-adv[open] summary em span { display: none; }
    .dvb-adv .bd { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; padding: 0 12px 12px; }
    .dvb-adv .bd .dvb-in { min-height: 40px; } .dvb-adv .bd .dvb-in input { height: 38px; font-size: 13px; }
    .dvb-adv .bd .tt { grid-column: 1 / -1; margin: 2px 2px -2px; font-size: 11px; font-weight: 800; color: #9f8cc4; }
    .dvb-bt { display: inline-flex; align-items: center; justify-content: center; gap: 8px; width: 100%; height: 50px; border: 0; border-radius: 15px; font-size: 15px; font-weight: 900; color: #fff; cursor: pointer;
        background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 8px 22px rgba(168, 85, 247, .4); }
    .dvb-bt:disabled { opacity: .6; }
    .dvb-bt svg { width: 18px; height: 18px; }
    /* .zip: escolher, arquivo escolhido e envio com a barrinha */
    .dvb-drop { display: flex; flex-direction: column; align-items: center; gap: 6px; width: 100%; padding: 20px 12px; margin: 0 0 12px; border-radius: 16px; cursor: pointer; text-align: center;
        border: 2px dashed rgba(232, 121, 249, .55); background: radial-gradient(circle at 50% 0, rgba(168, 85, 247, .2), transparent 70%), rgba(0, 0, 0, .35); }
    .dvb-drop .ic { width: 52px; height: 52px; border-radius: 16px; display: grid; place-items: center; color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 0 18px rgba(168, 85, 247, .55); }
    .dvb-drop .ic svg { width: 26px; height: 26px; }
    .dvb-drop b { font-size: 14px; color: #fff; } .dvb-drop small { font-size: 11px; color: #9f8cc4; }
    .dvb-drop .dvb-cola { margin-top: 4px; pointer-events: none; }
    .dvb-zf { display: none; align-items: center; gap: 10px; padding: 10px; margin-bottom: 12px; border-radius: 14px; background: rgba(34, 197, 94, .08); border: 1px solid rgba(74, 222, 128, .4); }
    .dvb-zf.on { display: flex; }
    .dvb-zf .ic { width: 38px; height: 38px; flex: none; border-radius: 11px; display: grid; place-items: center; color: #fff; background: #16a34a; }
    .dvb-zf .ic svg { width: 19px; height: 19px; }
    .dvb-zf .tx { flex: 1; min-width: 0; } .dvb-zf b { display: block; font-size: 13px; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; } .dvb-zf small { font-size: 11px; color: #86efac; }
    .dvb-zf button { border: 0; background: none; font-size: 11.5px; font-weight: 800; color: #fecaca; cursor: pointer; }
    .dvb-up { display: none; flex-direction: column; align-items: center; gap: 6px; padding: 18px 12px 16px; margin-bottom: 12px; border-radius: 16px; text-align: center;
        border: 1.5px solid rgba(232, 121, 249, .45); background: radial-gradient(circle at 50% 30%, rgba(168, 85, 247, .28), transparent 65%), rgba(0, 0, 0, .4); }
    .dvb-up.on { display: flex; }
    .dvb-orb { position: relative; width: 104px; height: 104px; display: grid; place-items: center; margin-bottom: 4px; }
    .dvb-orb > span { position: absolute; border-radius: 50%; }
    .dvb-orb .r1 { inset: 0; border: 3px solid transparent; border-top-color: #e879f9; border-right-color: #a855f7; filter: drop-shadow(0 0 6px #e879f9); animation: dvbGira 1.4s linear infinite; }
    .dvb-orb .r2 { inset: 10px; border: 3px solid transparent; border-bottom-color: #c084fc; border-left-color: #7c3aed; filter: drop-shadow(0 0 6px #a855f7); animation: dvbGira 1s linear infinite reverse; }
    .dvb-orb .r3 { inset: -6px; border: 1.5px dashed rgba(232, 121, 249, .35); animation: dvbGira 6s linear infinite; }
    .dvb-orb .dt { inset: 0; animation: dvbGira 1.4s linear infinite; }
    .dvb-orb .dt::after { content: ""; position: absolute; top: -4px; left: 50%; width: 9px; height: 9px; margin-left: -4.5px; border-radius: 50%; background: #fff; box-shadow: 0 0 10px #e879f9, 0 0 18px #e879f9; }
    .dvb-orb .ic { position: relative; width: 56px; height: 56px; border-radius: 17px; display: grid; place-items: center; color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 0 22px rgba(168, 85, 247, .7); animation: dvbPulsa 1.6s ease-in-out infinite; }
    .dvb-orb .ic svg { width: 27px; height: 27px; animation: dvbSobe 1.2s ease-in-out infinite; }
    @keyframes dvbGira { to { transform: rotate(360deg); } }
    @keyframes dvbPulsa { 50% { transform: scale(1.07); box-shadow: 0 0 34px #e879f9; } }
    @keyframes dvbSobe { 0% { transform: translateY(4px); opacity: .4; } 50% { opacity: 1; } 100% { transform: translateY(-5px); opacity: 0; } }
    .dvb-up > b { font-size: 14.5px; color: #fff; word-break: break-word; } .dvb-up > small { font-size: 11px; color: var(--l2); }
    .dvb-pb { width: 100%; margin-top: 8px; }
    .dvb-pb .tr { position: relative; height: 12px; border-radius: 99px; overflow: hidden; background: rgba(255, 255, 255, .08); border: 1px solid rgba(192, 132, 252, .25); }
    .dvb-pb .tr i { position: absolute; left: 0; top: 0; bottom: 0; width: 0; border-radius: 99px; background: linear-gradient(90deg, #7c3aed, #c026d3, #e879f9); box-shadow: 0 0 12px #e879f9; transition: width .25s; }
    .dvb-pb .tr i::after { content: ""; position: absolute; inset: 0; background: repeating-linear-gradient(115deg, rgba(255, 255, 255, .25) 0 8px, transparent 8px 16px); background-size: 32px 100%; animation: dvbListra .8s linear infinite; }
    @keyframes dvbListra { to { background-position: 32px 0; } }
    .dvb-pb .ln { display: flex; justify-content: space-between; margin-top: 6px; font-size: 11.5px; font-weight: 800; color: var(--l); }
    .dvb-pb .ln em { font-style: normal; font-weight: 600; color: #9f8cc4; }
    .dvb-cancela { border: 0; background: none; margin-top: 6px; font-size: 11.5px; font-weight: 800; color: #fecaca; cursor: pointer; }
    .dvb-up.ok { border-color: rgba(74, 222, 128, .55); background: radial-gradient(circle at 50% 30%, rgba(34, 197, 94, .22), transparent 65%), rgba(0, 0, 0, .4); }
    .dvb-up.ok .r1, .dvb-up.ok .r2, .dvb-up.ok .dt, .dvb-up.ok .dvb-cancela { display: none; }
    .dvb-up.ok .r3 { border-color: rgba(74, 222, 128, .5); }
    .dvb-up.ok .dvb-orb .ic { background: linear-gradient(135deg, #16a34a, #22c55e); box-shadow: 0 0 26px rgba(34, 197, 94, .7); animation: none; }
    .dvb-up.ok .dvb-orb .ic svg { animation: none; }
    .dvb-up.ok .dvb-pb .tr i { background: linear-gradient(90deg, #16a34a, #4ade80); box-shadow: 0 0 12px #22c55e; }
    .dvb-up.ok .dvb-pb .tr i::after { display: none; }
    @media (prefers-reduced-motion: reduce) { .dvb-orb > span, .dvb-orb .ic, .dvb-orb .ic svg, .dvb-pb .tr i::after { animation: none !important; } }
</style>

<section class="content dvb">
    <div class="container-fluid dvb-wrap">
        @if (session('dvbOk'))<div class="dvb-aviso ok">{{ session('dvbOk') }}</div>@endif
        @if (session('dvbErro'))<div class="dvb-aviso erro">{{ session('dvbErro') }}</div>@endif
        @if ($errors->any())<div class="dvb-aviso erro">{{ $errors->first() }}</div>@endif
        @if ($erroLista)<div class="dvb-aviso erro">{{ $erroLista }}</div>@endif

        {{-- ===== TELA 1: os bots ===== --}}
        <div class="dvb-tela" id="dvbTelaLista" @if ($dvAbrirForm) hidden @endif>
            <div class="dvbh">
                <img class="dvbh-ca" src="/img/dvcl-sv-castelo.webp?v=1" alt="" onerror="this.remove()">
                <img class="dvbh-ic" src="/img/dvcl-srv-solto.webp?v=1" alt="" onerror="this.remove()">
                <div class="dvbh-tx"><h1>Bots Prontos</h1><small>Os bots que o cliente liga em 1 toque</small></div>
            </div>
            <div class="dvb-abas">
                <button type="button" class="dvb-aba on" data-aba="meus" onclick="dvbAba('meus')">{!! $dvSvgCr !!} Meus bots <em>{{ $dvTodos->where('categoria', 'meus')->count() }}</em></button>
                <button type="button" class="dvb-aba" data-aba="parceiros" onclick="dvbAba('parceiros')">{!! $dvSvgUs !!} Parceiros <em>{{ $dvTodos->where('categoria', 'parceiros')->count() }}</em></button>
            </div>
            <button type="button" class="dvb-nb p" onclick="dvbTela('form')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>Adicionar bot</button>
            @foreach ($dvGrupos as $cat => $g)
                @php $lista = $dvTodos->where('categoria', $cat)->values(); @endphp
                <div class="dvb-grade" data-grupo="{{ $cat }}" @if ($cat !== 'meus') hidden @endif>
                    @forelse ($lista as $b)
                        @php $cor = $dvCores[$loop->index % 4]; $zip = str_contains($b['link'], '/dvcl-zips/'); @endphp
                        <div class="dvb-c" style="--c: {{ $cor[1] }}">
                            <b title="{{ $b['nome'] }}">{{ $b['nome'] }}</b>
                            @if ($b['autor'])<span class="por">por {{ $b['autor'] }}</span>@endif
                            <img src="/img/dvcl-sv-{{ $cor[0] }}-solto.webp?v=1" alt="" loading="lazy">
                            <div class="dvb-mt">
                                <span class="g">{!! $dvSvgUs !!}{{ $b['clientes'] }} usando</span>
                                @if ($zip)
                                    <span>{!! $dvSvgZip !!}.zip</span>
                                @else
                                    <span>{!! $dvSvgGh !!}GitHub</span>
                                @endif
                            </div>
                            <details class="dvb-menu">
                                <summary aria-label="Opções"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.8" stroke-linecap="round"><circle cx="12" cy="5" r="1"/><circle cx="12" cy="12" r="1"/><circle cx="12" cy="19" r="1"/></svg></summary>
                                <div class="dvb-menu-cx">
                                    <form method="post" action="{{ route('admin.dvclbots.categoria', $b['id']) }}">
                                        @csrf
                                        <input type="hidden" name="categoria" value="{{ $cat === 'meus' ? 'parceiros' : 'meus' }}">
                                        <button><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M7 4v16M7 20l-3-3M7 20l3-3M17 20V4M17 4l-3 3M17 4l3 3"/></svg>{{ $cat === 'meus' ? 'Passar pra Parceiros' : 'Passar pra Meus bots' }}</button>
                                    </form>
                                    <form method="post" action="{{ route('admin.dvclbots.destroy', $b['id']) }}" onsubmit="return dvbTirar(this, @js($b['nome']), {{ $b['clientes'] }})">
                                        @csrf
                                        @method('DELETE')
                                        <button class="x"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4h8v2M6 6l1 14h10l1-14"/></svg>Tirar do Bot Pronto</button>
                                    </form>
                                </div>
                            </details>
                        </div>
                    @empty
                        <div class="dvb-vazio">{{ $cat === 'meus' ? 'Nenhum bot seu ainda. Toque em Adicionar bot.' : 'Nenhum bot de parceiro ainda. Adicione e escolha "Parceiros".' }}</div>
                    @endforelse
                </div>
            @endforeach
            <form method="post" action="{{ route('admin.dvclbots.sincronizar') }}">@csrf<button class="dvb-sinc"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 12a9 9 0 0 1-15.5 6.3L3 16M3 12a9 9 0 0 1 15.5-6.3L21 8M21 3v5h-5M3 21v-5h5"/></svg>Algum bot não aparece pros clientes? Atualizar a loja</button></form>
        </div>

        {{-- ===== TELA 2: adicionar bot ===== --}}
        <div class="dvb-tela" id="dvbTelaForm" @unless ($dvAbrirForm) hidden @endunless>
            <div class="dvbh">
                <img class="dvbh-ca" src="/img/dvcl-sv-castelo.webp?v=1" alt="" onerror="this.remove()">
                <img class="dvbh-ic" src="/img/dvcl-srv-solto.webp?v=1" alt="" onerror="this.remove()">
                <div class="dvbh-tx"><h1>Adicionar bot</h1><small>Cole o link do GitHub ou mande o .zip</small></div>
            </div>
            <div class="dvb-nav">
                <button type="button" class="dvb-nb" onclick="dvbTela('lista')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round" stroke-linejoin="round"><path d="M15 5l-7 7 7 7"/></svg>Voltar</button>
                <button type="button" class="dvb-nb" onclick="dvbTela('lista')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7" rx="2"/><rect x="14" y="3" width="7" height="7" rx="2"/><rect x="3" y="14" width="7" height="7" rx="2"/><rect x="14" y="14" width="7" height="7" rx="2"/></svg>Ver meus bots <em>{{ $dvTodos->count() }}</em></button>
            </div>

            <form class="dvb-card" id="dvbForm" method="post" action="{{ route('admin.dvclbots.store') }}" enctype="multipart/form-data">
                @csrf
                <div class="dvb-sec"><u>1</u>De onde vem o bot<i></i></div>
                <div class="dvb-or">
                    <label><input type="radio" name="origem" value="link" {{ old('origem', 'link') === 'link' ? 'checked' : '' }} onchange="dvbOrigem()"><span class="ic">{!! $dvSvgGh !!}</span><span><b>GitHub</b><small>Atualiza sozinho</small></span></label>
                    <label><input type="radio" name="origem" value="zip" {{ old('origem') === 'zip' ? 'checked' : '' }} onchange="dvbOrigem()"><span class="ic">{!! $dvSvgZip !!}</span><span><b>Arquivo .zip</b><small>Até 200 MB</small></span></label>
                </div>

                <div id="dvbOrLink" class="dvb-f">
                    <label for="dvbLink">Link do repositório</label>
                    <div class="dvb-in">{!! $dvSvgGh !!}<input id="dvbLink" name="link" value="{{ old('link') }}" placeholder="github.com/DOCTOR-VALEYARD/meu-bot" autocomplete="off" inputmode="url" oninput="dvbConfere()"><button type="button" class="dvb-cola" id="dvbCola" onclick="dvbColar()"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="8" y="3" width="8" height="4" rx="1"/><path d="M16 5h2a2 2 0 0 1 2 2v12a2 2 0 0 1-2 2H6a2 2 0 0 1-2-2V7a2 2 0 0 1 2-2h2"/></svg><span>Colar</span></button></div>
                    <div class="dvb-achei" id="dvbAchei">{!! $dvSvgOk !!}<span></span></div>
                </div>

                <div id="dvbOrZip" style="display:none">
                    <input type="file" id="dvbZip" name="zip" accept=".zip,application/zip" hidden onchange="dvbZipEscolhido()">
                    <label class="dvb-drop" id="dvbDrop" for="dvbZip">
                        <span class="ic">{!! $dvSvgUp !!}</span>
                        <b>Toque pra escolher o .zip</b>
                        <small>Até 200 MB · sem a pasta node_modules fica bem menor</small>
                        <span class="dvb-cola">{!! $dvSvgArq !!}Escolher arquivo</span>
                    </label>
                    <div class="dvb-zf" id="dvbZf"><span class="ic">{!! $dvSvgZip !!}</span><span class="tx"><b id="dvbZfN"></b><small id="dvbZfT"></small></span><button type="button" onclick="document.getElementById('dvbZip').click()">Trocar</button></div>
                    <div class="dvb-up" id="dvbUp">
                        <div class="dvb-orb"><span class="r3"></span><span class="r1"></span><span class="r2"></span><span class="dt"></span><div class="ic" id="dvbUpIc">{!! $dvSvgUp !!}</div></div>
                        <b id="dvbUpT">Enviando</b>
                        <small id="dvbUpS">Não feche a tela enquanto a barrinha enche</small>
                        <div class="dvb-pb"><div class="tr"><i id="dvbUpBar"></i></div><div class="ln"><span id="dvbUpP">0%</span><em id="dvbUpMb"></em></div></div>
                        <button type="button" class="dvb-cancela" id="dvbUpX" onclick="dvbCancelar()">Cancelar</button>
                    </div>
                </div>

                <div class="dvb-sec"><u>2</u>Como o cliente vê<i></i></div>
                <div class="dvb-f">
                    <label for="dvbNome">Nome do bot</label>
                    <div class="dvb-in"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20.6 13.4 13.4 20.6a2 2 0 0 1-2.8 0L3 13V3h10l7.6 7.6a2 2 0 0 1 0 2.8z"/><circle cx="7.5" cy="7.5" r="1.5"/></svg><input id="dvbNome" name="nome" required maxlength="60" value="{{ old('nome') }}" placeholder="Ex: Nagatoro (WhatsApp)" oninput="dvbPrevia()"></div>
                </div>
                <div class="dvb-f">
                    <label for="dvbDesc"><span>Descrição curta <small>(opcional)</small></span><small id="dvbDescN">0/160</small></label>
                    <div class="dvb-in"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M4 6h16M4 12h10M4 18h7"/></svg><input id="dvbDesc" name="desc" maxlength="160" value="{{ old('desc') }}" placeholder="Ex: Música, figurinhas e proteção de grupo" oninput="dvbPrevia()"></div>
                </div>

                <div class="dvb-sec"><u>3</u>Em qual lista<i></i></div>
                <div class="dvb-lst">
                    <label><input type="radio" name="categoria" value="meus" {{ old('categoria', 'meus') === 'meus' ? 'checked' : '' }} onchange="dvbAutor()">{!! $dvSvgCr !!}Meus bots</label>
                    <label><input type="radio" name="categoria" value="parceiros" {{ old('categoria') === 'parceiros' ? 'checked' : '' }} onchange="dvbAutor()">{!! $dvSvgUs !!}Parceiros</label>
                </div>
                <div id="dvbAutor" class="dvb-f" style="display:none">
                    <label for="dvbAutorIn"><span>Nome do parceiro</span><small>aparece "por ..." no cartão</small></label>
                    <div class="dvb-in">{!! $dvSvgUs !!}<input id="dvbAutorIn" name="autor" maxlength="40" value="{{ old('autor') }}" placeholder="Ex: nome do parceiro" oninput="dvbPrevia()"></div>
                </div>

                <div class="dvb-pv">
                    <div class="dvb-c" style="--c: #a855f7">
                        <b id="dvbPvN">Nome do bot</b>
                        <span class="por" id="dvbPvA" style="display:none"></span>
                        <img src="/img/dvcl-sv-roxo-solto.webp?v=1" alt="">
                        <div class="dvb-mt"><span class="g">{!! $dvSvgUs !!}0 usando</span><span id="dvbPvO">{!! $dvSvgGh !!}GitHub</span></div>
                    </div>
                    <p><b>Assim ele aparece</b>na lista de bots e pro cliente na hora de criar o servidor.</p>
                </div>

                <details class="dvb-adv" id="dvbMaisOp" {{ old('arquivo') || old('branch') || old('usuario') ? 'open' : '' }}>
                    <summary><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="3"/><path d="M12 2v3M12 19v3M4.2 4.2l2.1 2.1M17.7 17.7l2.1 2.1M2 12h3M19 12h3M4.2 19.8l2.1-2.1M17.7 6.3l2.1-2.1"/></svg>Opções avançadas<em><span id="dvbAdvTx">arquivo, branch, privado ›</span></em></summary>
                    <div class="bd">
                        <div class="dvb-in">{!! $dvSvgArq !!}<input id="dvbArq" name="arquivo" value="{{ old('arquivo') }}" placeholder="arquivo (ex: bot.js)"></div>
                        <div class="dvb-in dvb-sl"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="6" cy="6" r="2.5"/><circle cx="6" cy="18" r="2.5"/><circle cx="18" cy="8" r="2.5"/><path d="M6 8.5v7M18 10.5c0 4-6 3-11 5.5"/></svg><input id="dvbBr" name="branch" value="{{ old('branch') }}" placeholder="branch"></div>
                        <span class="tt dvb-sl">Repositório privado? (deixe vazio se for público)</span>
                        <div class="dvb-in dvb-sl"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="4"/><path d="M4 21c1-4 4-6 8-6s7 2 8 6"/></svg><input name="usuario" value="{{ old('usuario') }}" placeholder="usuário" autocomplete="off"></div>
                        <div class="dvb-in dvb-sl"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="11" width="16" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/></svg><input name="token" type="password" placeholder="token" autocomplete="new-password"></div>
                    </div>
                </details>

                <button class="dvb-bt" id="dvbBt"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg><span>Adicionar ao Bot Pronto</span></button>
            </form>
        </div>
    </div>
</section>

<script>
    var dvbSvg = { gh: @js($dvSvgGh), zip: @js($dvSvgZip), ok: @js($dvSvgOk) };
    function dvbTela(t) {
        document.getElementById('dvbTelaLista').hidden = t !== 'lista';
        document.getElementById('dvbTelaForm').hidden = t !== 'form';
        window.scrollTo(0, 0);
        try { history.replaceState(null, '', t === 'form' ? '#adicionar' : location.pathname); } catch (e) {}
    }
    if (location.hash === '#adicionar') dvbTela('form');
    function dvbAba(c) {
        document.querySelectorAll('.dvb-aba').forEach(function (b) { b.classList.toggle('on', b.dataset.aba === c); });
        document.querySelectorAll('.dvb-grade').forEach(function (v) { v.hidden = v.dataset.grupo !== c; });
        try { localStorage.setItem('dvbAba', c); } catch (e) {}
    }
    try { if (localStorage.getItem('dvbAba') === 'parceiros') dvbAba('parceiros'); } catch (e) {}
    document.addEventListener('click', function (e) { document.querySelectorAll('.dvb-menu[open]').forEach(function (m) { if (!m.contains(e.target)) m.removeAttribute('open'); }); });

    function dvbEhZip() { var r = document.querySelector('input[name="origem"]:checked'); return !!r && r.value === 'zip'; }
    function dvbOrigem() {
        var z = dvbEhZip();
        document.getElementById('dvbOrLink').style.display = z ? 'none' : '';
        document.getElementById('dvbOrZip').style.display = z ? '' : 'none';
        document.getElementById('dvbLink').required = !z; document.getElementById('dvbZip').required = z;
        if (z) { document.getElementById('dvbLink').value = ''; document.getElementById('dvbAchei').className = 'dvb-achei'; }
        else { document.getElementById('dvbZip').value = ''; dvbZipEscolhido(); }
        document.querySelectorAll('.dvb-sl').forEach(function (el) { el.style.display = z ? 'none' : ''; });
        document.getElementById('dvbAdvTx').textContent = z ? 'arquivo principal ›' : 'arquivo, branch, privado ›';
        dvbPrevia();
    }
    function dvbAutor() {
        var r = document.querySelector('input[name="categoria"]:checked');
        document.getElementById('dvbAutor').style.display = r && r.value === 'parceiros' ? 'block' : 'none';
        dvbPrevia();
    }
    function dvbPrevia() {
        var n = document.getElementById('dvbNome').value.trim(), d = document.getElementById('dvbDesc').value;
        var r = document.querySelector('input[name="categoria"]:checked'), p = r && r.value === 'parceiros', a = document.getElementById('dvbAutorIn').value.trim();
        document.getElementById('dvbPvN').textContent = n || 'Nome do bot';
        var pa = document.getElementById('dvbPvA'); pa.style.display = p && a ? '' : 'none'; pa.textContent = 'por ' + a;
        document.getElementById('dvbPvO').innerHTML = dvbEhZip() ? dvbSvg.zip + '.zip' : dvbSvg.gh + 'GitHub';
        document.getElementById('dvbDescN').textContent = d.length + '/160';
    }
    // botão Colar: pega o que você copiou e já coloca no campo
    function dvbColar() {
        var i = document.getElementById('dvbLink'), b = document.getElementById('dvbCola');
        function marca() { b.querySelector('span').textContent = 'Colado'; setTimeout(function () { b.querySelector('span').textContent = 'Colar'; }, 1800); }
        if (navigator.clipboard && navigator.clipboard.readText) {
            navigator.clipboard.readText().then(function (t) { t = (t || '').trim(); if (t) { i.value = t; marca(); dvbConfere(); } else i.focus(); }, function () { i.focus(); });
        } else i.focus();
    }
    // confere no GitHub se o repositório existe e sugere o nome
    var dvbT = null;
    function dvbTitulo(s) { return s.replace(/[-_.]+/g, ' ').trim().replace(/\b\w/g, function (c) { return c.toUpperCase(); }); }
    function dvbConfere() {
        clearTimeout(dvbT);
        var inp = document.getElementById('dvbLink'), el = document.getElementById('dvbAchei'), v = inp.value.trim();
        var m = v.match(/github\.com\/([A-Za-z0-9_.-]+)\/([A-Za-z0-9_.-]+?)(?:\.git)?\/?$/);
        if (!m) { el.className = 'dvb-achei'; return; }
        if (!/^https?:\/\//.test(v)) inp.value = 'https://' + v.replace(/^\/+/, '');
        dvbT = setTimeout(function () {
            fetch('https://api.github.com/repos/' + m[1] + '/' + m[2]).then(function (r) { return r.ok ? r.json() : null; }).then(function (j) {
                if (!j) { el.className = 'dvb-achei on ruim'; el.querySelector('span').textContent = 'Não achei público. Se for privado, coloque usuário e token nas opções avançadas.'; return; }
                el.className = 'dvb-achei on'; el.querySelector('span').textContent = 'Achei o repositório: ' + j.name;
                var n = document.getElementById('dvbNome'); if (!n.value.trim()) { n.value = dvbTitulo(j.name); dvbPrevia(); }
                fetch('https://api.github.com/repos/' + m[1] + '/' + m[2] + '/contents/package.json').then(function (r) { return r.ok ? r.json() : null; }).then(function (p) {
                    try { var pk = JSON.parse(atob((p.content || '').replace(/\s/g, ''))); if (pk.main) el.querySelector('span').textContent = 'Achei o repositório: ' + j.name + ' · arquivo ' + pk.main; } catch (e) {}
                }).catch(function () {});
            }).catch(function () { el.className = 'dvb-achei'; });
        }, 450);
    }
    function dvbMb(b) { return (b / 1048576).toFixed(1).replace('.', ',') + ' MB'; }
    function dvbZipEscolhido() {
        var f = document.getElementById('dvbZip').files[0], zf = document.getElementById('dvbZf');
        document.getElementById('dvbDrop').style.display = f ? 'none' : '';
        zf.classList.toggle('on', !!f);
        if (!f) return;
        document.getElementById('dvbZfN').textContent = f.name;
        document.getElementById('dvbZfT').textContent = dvbMb(f.size) + (f.size > 200 * 1048576 ? ' · grande demais (máximo 200 MB)' : ' · pronto pra enviar');
        var n = document.getElementById('dvbNome'); if (!n.value.trim()) { n.value = dvbTitulo(f.name.replace(/\.zip$/i, '')); dvbPrevia(); }
    }
    // envio do .zip com a barrinha enchendo
    var dvbXhr = null;
    function dvbCancelar() { if (dvbXhr) dvbXhr.abort(); }
    document.getElementById('dvbForm').addEventListener('submit', function (e) {
        var form = this, bt = document.getElementById('dvbBt'), f = document.getElementById('dvbZip').files[0];
        if (!dvbEhZip() || !f || !window.FormData || !window.XMLHttpRequest) { bt.disabled = true; bt.querySelector('span').textContent = 'Adicionando... (pode levar 1 minuto)'; return; }
        e.preventDefault();
        if (f.size > 200 * 1048576) { Swal.fire({ icon: 'info', title: 'Arquivo grande demais', text: 'O máximo é 200 MB. Tire a pasta node_modules do .zip e tente de novo.' }); return; }
        var up = document.getElementById('dvbUp'), bar = document.getElementById('dvbUpBar'), pc = document.getElementById('dvbUpP'), mb = document.getElementById('dvbUpMb');
        var T = document.getElementById('dvbUpT'), S = document.getElementById('dvbUpS'), ic = document.getElementById('dvbUpIc'), icUp = ic.innerHTML;
        document.getElementById('dvbZf').classList.remove('on'); up.className = 'dvb-up on'; ic.innerHTML = icUp;
        T.textContent = 'Enviando ' + f.name; S.textContent = 'Não feche a tela enquanto a barrinha enche';
        bar.style.width = '0%'; pc.textContent = '0%'; mb.textContent = '0 de ' + dvbMb(f.size);
        bt.disabled = true; bt.querySelector('span').textContent = 'Enviando...';
        up.scrollIntoView({ behavior: 'smooth', block: 'center' });
        var x = dvbXhr = new XMLHttpRequest(), ini = Date.now();
        x.open('POST', form.action);
        x.upload.onprogress = function (ev) {
            if (!ev.lengthComputable) return;
            var p = Math.min(100, Math.round(ev.loaded / ev.total * 100)), s = (Date.now() - ini) / 1000, falta = p > 0 ? Math.max(0, Math.round(s * (100 - p) / p)) : 0;
            bar.style.width = p + '%'; pc.textContent = p + '%';
            mb.textContent = dvbMb(ev.loaded) + ' de ' + dvbMb(ev.total) + (p < 100 ? ' · ' + falta + 's' : '');
            if (p >= 100) { T.textContent = 'Quase lá...'; S.textContent = 'Instalando o bot no Bot Pronto'; }
        };
        x.onload = function () {
            dvbXhr = null;
            up.classList.add('ok'); ic.innerHTML = dvbSvg.ok;
            T.textContent = f.name + ' enviado!'; S.textContent = dvbMb(f.size);
            bar.style.width = '100%'; pc.textContent = '100%';
            setTimeout(function () { document.open(); document.write(x.responseText); document.close(); try { history.replaceState(null, '', x.responseURL || location.pathname); } catch (er) {} }, 900);
        };
        function falhou(msg) {
            dvbXhr = null; up.className = 'dvb-up'; document.getElementById('dvbZf').classList.add('on');
            bt.disabled = false; bt.querySelector('span').textContent = 'Adicionar ao Bot Pronto';
            if (msg) Swal.fire({ icon: 'error', title: 'Não deu pra enviar', text: msg });
        }
        x.onerror = function () { falhou('A internet caiu no meio do envio. Tente de novo.'); };
        x.onabort = function () { falhou(''); };
        x.send(new FormData(form));
    });
    dvbOrigem(); dvbAutor(); dvbPrevia(); dvbZipEscolhido();
    if (document.getElementById('dvbLink').value) dvbConfere();

    function dvbTirar(form, nome, clientes) {
        if (form.dataset.ok) return true;
        if (clientes > 0) {
            Swal.fire({ icon: 'info', title: 'Ainda tem clientes', html: `${clientes} ${clientes == 1 ? 'cliente usa' : 'clientes usam'} o <b>${nome}</b>.<br>Apague os servidores dele antes de tirar o bot.`, confirmButtonText: 'Entendi' });
            return false;
        }
        Swal.fire({ title: 'Tirar o bot?', html: `<b>${nome}</b> sai do Bot Pronto e ninguém mais consegue criar com ele.`, showCancelButton: true,
            confirmButtonText: 'Tirar', cancelButtonText: 'Voltar', confirmButtonColor: '#dc2626', reverseButtons: true })
            .then(r => { if (r.isConfirmed) { form.dataset.ok = 1; form.submit(); } });
        return false;
    }
</script>
@endsection
FIMDVCL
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

# bot enviado em .zip pelo dono (Bots Prontos > Subir arquivo .zip)
case "${GIT_ADDRESS}" in *.zip)
  command -v unzip >/dev/null 2>&1 || { apt-get update -y >/dev/null 2>&1; apt-get install -y unzip curl ca-certificates >/dev/null 2>&1; }
  echo "DVCLhost: baixando o bot (.zip) ..."
  rm -rf /tmp/dvcl-bot /tmp/dvcl-bot.zip; mkdir -p /tmp/dvcl-bot
  ok=0; for i in 1 2 3; do curl -fsSL "${GIT_ADDRESS}" -o /tmp/dvcl-bot.zip && ok=1 && break; echo "DVCLhost: tentativa $i falhou"; sleep 3; done
  [ "$ok" = 1 ] && unzip -q -o /tmp/dvcl-bot.zip -d /tmp/dvcl-bot || { echo "DVCLhost: ERRO - não consegui baixar ou abrir o .zip do bot."; exit 1; }
  # se o zip tem só uma pasta por dentro, usa o que está nela
  D=/tmp/dvcl-bot; while [ "$(ls -A "$D" | wc -l)" = 1 ] && [ -d "$D/$(ls -A "$D")" ]; do D="$D/$(ls -A "$D")"; done
  cp -a "$D"/. /mnt/server/   # junta com o que já tiver (sessões e dados ficam)
  rm -rf /tmp/dvcl-bot /tmp/dvcl-bot.zip
  [ "$(ls -A /mnt/server)" ] || { echo "DVCLhost: ERRO - a pasta ficou vazia."; exit 1; }
  echo "DVCLhost: arquivos do bot: $(ls /mnt/server | head -12 | tr '\n' ' ')"
  echo "DVCLhost: instalação concluída."
  exit 0 ;;
esac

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
install -m 755 -o root -g root $T/dvcl-botpronto /usr/local/bin/dvcl-botpronto
mkdir -p "$L/public/dvcl-zips" && chown www-data:www-data "$L/public/dvcl-zips"
mkdir -p /root/dvclhost-kit/eggs && cp $T/instalar.sh /root/dvclhost-kit/eggs/instalar.sh   # instalador novo: aceita bot em .zip
echo 'www-data ALL=(root) NOPASSWD: /usr/local/bin/dvcl-botpronto' > /etc/sudoers.d/dvcl-botpronto
chmod 440 /etc/sudoers.d/dvcl-botpronto
visudo -cf /etc/sudoers.d/dvcl-botpronto >/dev/null || { rm -f /etc/sudoers.d/dvcl-botpronto; echo "Erro na permissão do helper."; exit 1; }
cp $T/DvclBotsController.php "$L/app/Http/Controllers/Admin/DvclBotsController.php"
cp $T/rotas.php "$L/routes/dvcl-bots.php"
grep -q "dvcl-bots.php" "$L/routes/web.php" || printf "\nrequire __DIR__ . '/dvcl-bots.php';\n" >> "$L/routes/web.php"
php -l "$L/routes/web.php" >/dev/null 2>&1 || { echo "Erro nas rotas."; exit 1; }
mkdir -p "$L/themes/DVCL/views/admin/dvclbots" && cp $T/index.blade.php "$L/themes/DVCL/views/admin/dvclbots/index.blade.php"
[[ -f "$L/storage/app/dvcl-bots.json" ]] || echo '{}' > "$L/storage/app/dvcl-bots.json"
chown -R www-data:www-data "$L/app/Http/Controllers/Admin/DvclBotsController.php" "$L/routes" "$L/themes/DVCL" "$L/storage/app/dvcl-bots.json"
(cd $L && php artisan route:clear >/dev/null 2>&1; php artisan view:clear >/dev/null 2>&1; php artisan cache:clear >/dev/null 2>&1)
rm -rf $T
if sudo -u www-data sudo -n /usr/local/bin/dvcl-botpronto listar >/dev/null 2>&1; then
  echo -e "\033[1;32m[✔]\033[0m Página Bots Prontos pronta! Entre em https://$(grep -oP '^APP_URL=https?://\K[^/ ]+' $L/.env 2>/dev/null || echo 'sua-loja')/admin/bots-prontos"
else
  echo -e "\033[1;33m[!]\033[0m Página instalada, mas o painel não respondeu ao teste. Confira se o Pterodactyl está funcionando."
fi
