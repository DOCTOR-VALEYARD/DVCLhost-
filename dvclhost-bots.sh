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
    [[ "$DV_LINK" =~ ^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$ ]] || { echo "ERRO=Link inválido. Use https://github.com/DONO/REPOSITORIO"; exit 1; }
    [[ -n "$DV_NOME" ]] || { echo "ERRO=Coloque o nome do bot"; exit 1; }
    T="$DV_LINK.git"; [[ -n "$DV_USUARIO" && -n "$DV_TOKEN" ]] && T="https://${DV_USUARIO}:${DV_TOKEN}@${DV_LINK#https://}.git"
    GIT_TERMINAL_PROMPT=0 timeout 30 git ls-remote "$T" >/dev/null 2>&1 || { echo "ERRO=Não deu pra abrir esse repositório. Confira o link (e o token, se for privado)"; exit 1; }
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
            'link' => ['required', 'string', 'max:200', 'regex:#^https://github\.com/[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+(\.git)?/?$#'],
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
            'link.required' => 'Cole o link do GitHub do bot.',
            'nome.required' => 'Dê um nome pro bot.',
        ]);
        $limpa = fn ($s) => trim(str_replace(['|', "\n", "\r"], ' ', (string) $s));
        $dados = [
            'nome' => $limpa($d['nome']), 'desc' => $limpa($d['desc'] ?? ''), 'link' => $limpa($d['link']),
            'arquivo' => $limpa($d['arquivo'] ?? ''), 'branch' => $limpa($d['branch'] ?? ''),
            'usuario' => $limpa($d['usuario'] ?? ''), 'token' => $limpa($d['token'] ?? ''),
        ];
        $saida = $this->rodar(['adicionar', base64_encode(json_encode($dados, JSON_UNESCAPED_UNICODE))]);
        if (!preg_match('/EGG_ID=(\d+)/', $saida, $m)) {
            $erro = preg_match('/ERRO=(.*)/', $saida, $e) ? trim($e[1]) : 'Não deu certo. Confira se rodou o comando dvclhost-bots na VPS.';
            return back()->withInput($r->except('token'))->with('dvbErro', $erro);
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
@endphp
<style>
    .dvb, .dvb * { box-sizing: border-box; }
    .dvb { --l: #e9d5ff; --l2: #b9a6dd; }
    .dvb-card { border-radius: 20px; padding: 16px; margin-bottom: 14px; background: rgba(14, 6, 28, .82); border: 1px solid rgba(192, 132, 252, .28); box-shadow: 0 10px 30px rgba(0, 0, 0, .35); }
    .dvb-topo { display: flex; align-items: center; gap: 12px; margin-bottom: 14px; }
    .dvb-topo-ico { flex: none; width: 44px; height: 44px; border-radius: 13px; display: grid; place-items: center; color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 6px 18px rgba(168, 85, 247, .45); }
    .dvb-topo-ico svg { width: 22px; height: 22px; }
    .dvb-topo h2 { margin: 0; font-size: 1.15rem; font-weight: 900; color: #fff; }
    .dvb-topo p { margin: 2px 0 0; font-size: .78rem; color: var(--l2); }
    .dvb-aviso { margin-bottom: 14px; padding: 12px 14px; border-radius: 14px; font-size: .85rem; font-weight: 700; }
    .dvb-aviso.ok { color: #bbf7d0; background: rgba(34, 197, 94, .12); border: 1px solid rgba(74, 222, 128, .45); }
    .dvb-aviso.erro { color: #fecaca; background: rgba(239, 68, 68, .12); border: 1px solid rgba(248, 113, 113, .45); }

    .dvb-rot { display: block; margin: 0 0 6px; font-size: .8rem; font-weight: 800; color: var(--l); }
    .dvb-rot small { font-weight: 600; color: var(--l2); }
    .dvb-in { width: 100%; height: 44px; padding: 0 13px; margin-bottom: 12px; border-radius: 12px; font-size: 14px; color: #fff; background: rgba(0, 0, 0, .45); border: 1.5px solid rgba(192, 132, 252, .3); outline: none; }
    .dvb-in:focus { border-color: #e879f9; box-shadow: 0 0 0 3px rgba(232, 121, 249, .18); }
    .dvb-in::placeholder { color: #7c6a9c; }
    .dvb-dupla { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
    .dvb-cats { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-bottom: 12px; }
    .dvb-cat { position: relative; display: block; padding: 11px 12px; border-radius: 14px; cursor: pointer; background: rgba(20, 8, 40, .8); border: 1.5px solid rgba(192, 132, 252, .25); }
    .dvb-cat input { position: absolute; opacity: 0; }
    .dvb-cat b { display: block; font-size: .88rem; color: #fff; }
    .dvb-cat small { display: block; font-size: .7rem; color: var(--l2); line-height: 1.3; }
    .dvb-cat:has(input:checked) { border-color: #e879f9; background: linear-gradient(135deg, rgba(124, 58, 237, .5), rgba(192, 38, 211, .25)); }
    .dvb-mais { margin: 0 0 12px; border-radius: 12px; border: 1px dashed rgba(192, 132, 252, .3); }
    .dvb-mais summary { padding: 10px 12px; font-size: .8rem; font-weight: 800; color: var(--l); cursor: pointer; list-style: none; }
    .dvb-mais summary::-webkit-details-marker { display: none; }
    .dvb-mais summary::before { content: "+ "; color: #e879f9; }
    .dvb-mais[open] summary::before { content: "– "; }
    .dvb-mais > div { padding: 0 12px 2px; }
    .dvb-bt { display: inline-flex; align-items: center; justify-content: center; gap: 8px; width: 100%; height: 48px; border: 0; border-radius: 14px; font-size: 15px; font-weight: 900; color: #fff; cursor: pointer;
        background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 8px 22px rgba(168, 85, 247, .4); }
    .dvb-bt:disabled { opacity: .6; }
    .dvb-bt svg { width: 18px; height: 18px; }

    .dvb-grupo { margin-bottom: 16px; }
    .dvb-grupo-tit { display: flex; align-items: center; gap: 8px; margin: 0 0 8px; font-size: .92rem; font-weight: 900; color: #fff; }
    .dvb-grupo-tit i { width: 9px; height: 9px; border-radius: 50%; background: var(--c); box-shadow: 0 0 8px var(--c); }
    .dvb-grupo-tit span { font-size: .72rem; font-weight: 600; color: var(--l2); }
    .dvb-lista { display: grid; gap: 8px; }
    @media (min-width: 992px) { .dvb-lista { grid-template-columns: repeat(2, 1fr); } }
    .dvb-it { display: flex; align-items: center; gap: 11px; padding: 11px; border-radius: 15px; background: rgba(20, 8, 40, .75); border: 1px solid rgba(192, 132, 252, .2); min-width: 0; }
    .dvb-av { flex: none; width: 44px; height: 44px; border-radius: 13px; display: grid; place-items: center; font-size: 1.15rem; font-weight: 900; color: #fff;
        background: linear-gradient(135deg, var(--c), #6d28d9); }
    .dvb-it-txt { flex: 1; min-width: 0; }
    .dvb-it-txt b { display: block; font-size: .92rem; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvb-it-txt span { display: block; font-size: .7rem; color: var(--l2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvb-it-bts { flex: none; display: flex; gap: 5px; }
    .dvb-mini { display: grid; place-items: center; width: 34px; height: 34px; padding: 0; border-radius: 10px; cursor: pointer; color: #fff; border: 1px solid rgba(255, 255, 255, .15); background: rgba(168, 85, 247, .25); }
    .dvb-mini svg { width: 15px; height: 15px; }
    .dvb-mini.x { background: rgba(239, 68, 68, .2); border-color: rgba(248, 113, 113, .4); color: #fecaca; }
    .dvb-vazio { padding: 16px; text-align: center; font-size: .8rem; color: var(--l2); border: 1.5px dashed rgba(192, 132, 252, .25); border-radius: 14px; }
    .dvb-sinc { display: block; margin: 4px auto 0; background: none; border: 0; font-size: .75rem; color: var(--l2); text-decoration: underline; cursor: pointer; }
</style>

<section class="content-header">
    <div class="container-fluid">
        <div class="mb-2 row">
            <div class="col-sm-6"><h1>Bots Prontos</h1></div>
            <div class="col-sm-6">
                <ol class="breadcrumb float-sm-right">
                    <li class="breadcrumb-item"><a href="{{ route('home') }}">Painel</a></li>
                    <li class="breadcrumb-item"><a class="text-muted" href="{{ route('admin.dvclbots.index') }}">Bots Prontos</a></li>
                </ol>
            </div>
        </div>
    </div>
</section>

<section class="content dvb">
    <div class="container-fluid">
        @if (session('dvbOk'))<div class="dvb-aviso ok">{{ session('dvbOk') }}</div>@endif
        @if (session('dvbErro'))<div class="dvb-aviso erro">{{ session('dvbErro') }}</div>@endif
        @if ($errors->any())<div class="dvb-aviso erro">{{ $errors->first() }}</div>@endif
        @if ($erroLista)<div class="dvb-aviso erro">{{ $erroLista }}</div>@endif

        <div class="dvb-card">
            <div class="dvb-topo">
                <div class="dvb-topo-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="8" width="16" height="12" rx="3"/><path d="M12 8V4M9 4h6"/><circle cx="9" cy="13.5" r="1.3"/><circle cx="15" cy="13.5" r="1.3"/><path d="M9.5 17.3h5"/></svg></div>
                <div>
                    <h2>Adicionar bot pelo link</h2>
                    <p>Cola o link do GitHub e o bot aparece pros clientes em todos os planos.</p>
                </div>
            </div>

            <form method="post" action="{{ route('admin.dvclbots.store') }}" onsubmit="this.querySelector('.dvb-bt').disabled = true; this.querySelector('.dvb-bt span').textContent = 'Adicionando... (até 30s)';">
                @csrf
                <label class="dvb-rot" for="dvbLink">Link do GitHub do bot</label>
                <input class="dvb-in" id="dvbLink" name="link" required value="{{ old('link') }}" placeholder="https://github.com/DOCTOR-VALEYARD/meu-bot" autocomplete="off">

                <label class="dvb-rot" for="dvbNome">Nome que o cliente vê</label>
                <input class="dvb-in" id="dvbNome" name="nome" required maxlength="60" value="{{ old('nome') }}" placeholder="Ex: Dark Queen (WhatsApp)">

                <span class="dvb-rot">Onde ele aparece</span>
                <div class="dvb-cats">
                    <label class="dvb-cat"><input type="radio" name="categoria" value="meus" {{ old('categoria', 'meus') === 'meus' ? 'checked' : '' }} onchange="dvbAutor()"><b>Meus bots</b><small>Os seus, do DOCTOR VALEYARD</small></label>
                    <label class="dvb-cat"><input type="radio" name="categoria" value="parceiros" {{ old('categoria') === 'parceiros' ? 'checked' : '' }} onchange="dvbAutor()"><b>Bots de parceiros</b><small>Feitos por parceiros</small></label>
                </div>
                <div id="dvbAutor" style="display:none">
                    <label class="dvb-rot" for="dvbAutorIn">Nome do parceiro <small>(aparece "por ..." no cartão)</small></label>
                    <input class="dvb-in" id="dvbAutorIn" name="autor" maxlength="40" value="{{ old('autor') }}" placeholder="Ex: Malvado">
                </div>

                <label class="dvb-rot" for="dvbDesc">Descrição curta <small>(opcional)</small></label>
                <input class="dvb-in" id="dvbDesc" name="desc" maxlength="160" value="{{ old('desc') }}" placeholder="Ex: Música, figurinhas e proteção de grupo">

                <details class="dvb-mais" {{ old('arquivo') || old('branch') || old('usuario') ? 'open' : '' }}>
                    <summary>Mais opções (arquivo principal, branch, repositório privado)</summary>
                    <div>
                        <div class="dvb-dupla">
                            <div><label class="dvb-rot" for="dvbArq">Arquivo principal</label><input class="dvb-in" id="dvbArq" name="arquivo" value="{{ old('arquivo') }}" placeholder="ex: bot.js"></div>
                            <div><label class="dvb-rot" for="dvbBr">Branch</label><input class="dvb-in" id="dvbBr" name="branch" value="{{ old('branch') }}" placeholder="principal"></div>
                        </div>
                        <label class="dvb-rot">Repositório privado? <small>(deixe vazio se for público)</small></label>
                        <div class="dvb-dupla">
                            <input class="dvb-in" name="usuario" value="{{ old('usuario') }}" placeholder="Usuário do GitHub" autocomplete="off">
                            <input class="dvb-in" name="token" type="password" placeholder="Token" autocomplete="new-password">
                        </div>
                    </div>
                </details>

                <button class="dvb-bt"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg><span>Adicionar ao Bot Pronto</span></button>
            </form>
        </div>

        <div class="dvb-card">
            <div class="dvb-topo">
                <div class="dvb-topo-ico" style="background:linear-gradient(135deg,#0ea5e9,#6366f1)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"/></svg></div>
                <div>
                    <h2>Bots no Bot Pronto</h2>
                    <p>{{ $dvTodos->count() }} {{ $dvTodos->count() == 1 ? 'bot' : 'bots' }} • sem limite, pode adicionar quantos quiser</p>
                </div>
            </div>

            @foreach ($dvGrupos as $cat => $g)
                @php $lista = $dvTodos->where('categoria', $cat); @endphp
                <div class="dvb-grupo" style="--c: {{ $g['cor'] }}">
                    <div class="dvb-grupo-tit"><i></i>{{ $g['titulo'] }} <span>• {{ $lista->count() }}</span></div>
                    @if ($lista->isEmpty())
                        <div class="dvb-vazio">{{ $cat === 'meus' ? 'Nenhum bot seu ainda.' : 'Nenhum bot de parceiro ainda. Adicione e escolha "Bots de parceiros".' }}</div>
                    @else
                        <div class="dvb-lista">
                            @foreach ($lista as $b)
                                <div class="dvb-it">
                                    <div class="dvb-av">{{ mb_strtoupper(mb_substr(preg_replace('/[^\p{L}\p{N}]/u', '', $b['nome']), 0, 1)) ?: '?' }}</div>
                                    <div class="dvb-it-txt">
                                        <b>{{ $b['nome'] }}</b>
                                        <span>{{ $b['clientes'] }} {{ $b['clientes'] == 1 ? 'cliente usando' : 'clientes usando' }}{{ $b['autor'] ? ' • por ' . $b['autor'] : '' }}</span>
                                        <span>{{ preg_replace('#^https://github\.com/#', '', $b['link']) }}</span>
                                    </div>
                                    <div class="dvb-it-bts">
                                        <form method="post" action="{{ route('admin.dvclbots.categoria', $b['id']) }}">
                                            @csrf
                                            <input type="hidden" name="categoria" value="{{ $cat === 'meus' ? 'parceiros' : 'meus' }}">
                                            <button class="dvb-mini" title="{{ $cat === 'meus' ? 'Passar pra Parceiros' : 'Passar pra Meus bots' }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M7 4v16M7 20l-3-3M7 20l3-3M17 20V4M17 4l-3 3M17 4l3 3"/></svg></button>
                                        </form>
                                        <form method="post" action="{{ route('admin.dvclbots.destroy', $b['id']) }}" onsubmit="return dvbTirar(this, @js($b['nome']), {{ $b['clientes'] }})">
                                            @csrf
                                            @method('DELETE')
                                            <button class="dvb-mini x" title="Tirar do Bot Pronto"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4h8v2M6 6l1 14h10l1-14"/></svg></button>
                                        </form>
                                    </div>
                                </div>
                            @endforeach
                        </div>
                    @endif
                </div>
            @endforeach

            <form method="post" action="{{ route('admin.dvclbots.sincronizar') }}">@csrf<button class="dvb-sinc">Algum bot não aparece pros clientes? Atualizar a loja</button></form>
        </div>
    </div>
</section>

<script>
    function dvbAutor() {
        const p = document.querySelector('input[name="categoria"]:checked')?.value === 'parceiros';
        document.getElementById('dvbAutor').style.display = p ? 'block' : 'none';
    }
    dvbAutor();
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
install -m 755 -o root -g root $T/dvcl-botpronto /usr/local/bin/dvcl-botpronto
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
