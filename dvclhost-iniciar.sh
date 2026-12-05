#!/usr/bin/env bash
# DVCLhost - "Como seu bot liga" no Terminal: o cliente pode ligar com npm start ou outros comandos (vazio = jeito padrão)
P=/var/www/pterodactyl; T=/tmp/dvcl-iniciar; rm -rf $T; mkdir -p $T
[[ -d "$P/public" ]] || { echo "Painel da DVCLhost não encontrado nesta VPS."; exit 1; }
cat > $T/comando-ajuste.php <<'FIMDVCL'
<?php
// DVCLhost: "Comandos pra ligar" — o cliente pode ligar o bot com npm start ou outros comandos.
// Vazio = liga do jeito padrão de sempre. Só nos tipos onde o cliente sobe o próprio projeto.
require '/var/www/pterodactyl/vendor/autoload.php';
$app = require '/var/www/pterodactyl/bootstrap/app.php';
$app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

use Pterodactyl\Models\Egg;
use Pterodactyl\Models\EggVariable;
use Pterodactyl\Models\Nest;
use Pterodactyl\Models\Server;

const CMD = 'if [ -n "${COMANDO_INICIAR}" ]; then echo "DVCLhost: ligando com: ${COMANDO_INICIAR}"; bash -c "${COMANDO_INICIAR}";';

function ajustar(string $st): string
{
    if (str_contains($st, 'COMANDO_INICIAR')) return $st;
    // Node: antes do "se tem arquivo principal"
    $node = 'if [ -n "${BOT_JS_FILE}" ] && [ -f "/home/container/${BOT_JS_FILE}" ]; then';
    if (str_contains($st, $node)) return str_replace($node, CMD . ' el' . substr($node, 0), $st);
    // Python e site: o último comando vira o "senão"
    foreach (['/usr/local/bin/python "/home/container/{{PY_FILE}}"', '/usr/local/bin/python -m http.server {{SERVER_PORT}} --bind 0.0.0.0 --directory /home/container/{{SITE_DIR}}'] as $fim) {
        $p = strrpos($st, $fim);
        if ($p !== false) return substr($st, 0, $p) . CMD . ' else ' . $fim . '; fi' . substr($st, $p + strlen($fim));
    }
    return $st;
}

$nests = Nest::whereIn('name', ['📦 Meu Próprio Bot', '✈️ Telegram e Discord', '🌐 Hospedar Site'])->pluck('id');
$e = 0; $s = 0;
foreach (Egg::whereIn('nest_id', $nests)->get() as $egg) {
    $antigo = $egg->startup;
    $novo = ajustar($antigo);
    if ($novo === $antigo && !str_contains($antigo, 'COMANDO_INICIAR')) { echo "PULEI {$egg->name}\n"; continue; }
    if (!EggVariable::where('egg_id', $egg->id)->where('env_variable', 'COMANDO_INICIAR')->exists()) {
        EggVariable::create([
            'egg_id' => $egg->id,
            'name' => 'Comandos pra ligar',
            'description' => 'Opcional. Ex: npm start. Vazio = liga do jeito padrão.',
            'env_variable' => 'COMANDO_INICIAR',
            'default_value' => '',
            'user_viewable' => true,
            'user_editable' => true,
            'rules' => 'nullable|string|max:500',
        ]);
    }
    if ($novo !== $antigo) {
        $egg->startup = $novo; $egg->save();
        $s += Server::where('egg_id', $egg->id)->where('startup', $antigo)->update(['startup' => $novo]);
    }
    $e++;
}
echo "COMANDO_OK $e tipos, $s servidores\n";
FIMDVCL
cat > "$P/public/dvcl-arquivos.js" <<'FIMDVCL'
/* DVCLhost — gerenciador de arquivos: aviso de apagar no tema, hora em que cada arquivo chegou e linhas com o fundo aparecendo */
(function () {
    if (window.__dvclArq) return; window.__dvclArq = true;

    const css = `
    /* linhas dos arquivos: um pouco transparentes, mas legíveis */
    div:has(> label > input[name="selectedFiles"]) {
        background: rgba(22, 10, 42, .66) !important; border: 1px solid rgba(192, 132, 252, .16) !important;
        border-radius: 11px !important; margin-bottom: 5px !important; transition: background .15s, border-color .15s;
    }
    div:has(> label > input[name="selectedFiles"]):hover { background: rgba(58, 24, 98, .74) !important; border-color: rgba(232, 121, 249, .45) !important; }
    div:has(> label > input[name="selectedFiles"]:checked) { background: rgba(88, 28, 135, .62) !important; border-color: rgba(232, 121, 249, .7) !important; }
    div:has(> label > input[name="selectedFiles"]) > a, div:has(> label > input[name="selectedFiles"]) > div { color: #f1eaff !important; font-weight: 600; }
    div:has(> label > input[name="selectedFiles"]) svg[data-icon="folder"] { color: #c084fc; }
    div:has(> label > input[name="selectedFiles"]) svg[data-icon="file-archive"] { color: #facc15; }

    /* hora do arquivo */
    .dvt { flex: none; margin-left: 6px; padding: 1px 7px; border-radius: 99px; font-size: 10.5px; font-weight: 800; white-space: nowrap; line-height: 1.55; letter-spacing: .2px;
        color: #d8c7f5; background: rgba(168, 85, 247, .14); border: 1px solid rgba(192, 132, 252, .25); }
    .dvt.novo { color: #bbf7d0; background: rgba(34, 197, 94, .16); border-color: rgba(74, 222, 128, .5); }
    .dvt.novo::before { content: ""; display: inline-block; width: 6px; height: 6px; margin-right: 5px; border-radius: 50%; vertical-align: 1px;
        background: #4ade80; box-shadow: 0 0 6px #4ade80; animation: dvtP 1.6s infinite; }
    @keyframes dvtP { 50% { opacity: .35; } }
    .dvt-orig { display: none !important; }
    /* três pontinhos em pé */
    div:has(> label > input[name="selectedFiles"]) svg[data-icon="ellipsis-h"] { transform: rotate(90deg); }
    div:has(> label > input[name="selectedFiles"]) > div:last-child button,
    div:has(> label > input[name="selectedFiles"]) > div:last-child > div { padding-left: 10px !important; padding-right: 12px !important; }

    /* aviso de apagar no tema da DVCLhost, só em cima da área dos arquivos */
    .dvx-cont { padding-left: var(--dvx-esq, 0px) !important; }
    .dvx-painel { width: min(400px, calc(100vw - var(--dvx-esq, 0px) - 28px)) !important; max-width: none !important; padding: 0 !important; border-radius: 22px !important;
        overflow: hidden; background: linear-gradient(180deg, #1c0b33, #0b0416) !important; border: 1px solid rgba(232, 121, 249, .55) !important;
        box-shadow: 0 0 0 1px rgba(0, 0, 0, .4), 0 24px 60px rgba(0, 0, 0, .6), 0 0 40px rgba(168, 85, 247, .35) !important; }
    .dvx-painel > :not(.dvx-cx) { position: absolute !important; width: 1px !important; height: 1px !important; overflow: hidden !important; opacity: 0 !important; pointer-events: none !important; }
    .dvx-fundo { background: rgba(5, 1, 12, .72) !important; }
    .dvx-cx { padding: 22px 20px 18px; text-align: center; color: #f3e8ff; font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; }
    .dvx-ico { position: relative; width: 66px; height: 66px; margin: 0 auto 12px; border-radius: 50%; display: grid; place-items: center; color: #fca5a5;
        background: radial-gradient(circle, rgba(239, 68, 68, .22), rgba(239, 68, 68, .06) 70%); border: 1.5px solid rgba(248, 113, 113, .55);
        box-shadow: 0 0 22px rgba(239, 68, 68, .35), inset 0 0 14px rgba(239, 68, 68, .2); }
    .dvx-ico::after { content: ""; position: absolute; inset: -6px; border-radius: 50%; border: 1px dashed rgba(248, 113, 113, .35); animation: dvxGira 12s linear infinite; }
    .dvx-ico svg { width: 34px; height: 34px; filter: drop-shadow(0 0 6px rgba(248, 113, 113, .6)); }
    .dvx-tampa { transform-origin: 39px 13px; animation: dvxTampa 2.4s ease-in-out infinite; }
    @keyframes dvxTampa { 0%, 55%, 100% { transform: rotate(0); } 70%, 85% { transform: rotate(18deg) translateY(-1px); } }
    @keyframes dvxGira { to { transform: rotate(360deg); } }
    .dvx-cx h3 { margin: 0 0 4px; font-size: 19px; font-weight: 900; color: #fff; }
    .dvx-cx p { margin: 0 0 14px; font-size: 13.5px; line-height: 1.45; color: #c9b6ea; }
    .dvx-lst { max-height: 170px; overflow: auto; margin: 0 0 14px; padding: 4px; border-radius: 14px; text-align: left;
        background: rgba(5, 2, 12, .6); border: 1px solid rgba(192, 132, 252, .22); }
    .dvx-it { display: flex; align-items: center; gap: 9px; padding: 8px 10px; border-radius: 10px; font-size: 14px; font-weight: 700; color: #fff; word-break: break-all; }
    .dvx-it + .dvx-it { border-top: 1px solid rgba(192, 132, 252, .1); }
    .dvx-it svg { flex: none; width: 17px; height: 17px; color: #f0abfc; }
    .dvx-mais { padding: 6px 10px 4px; font-size: 12px; color: #a993cf; }
    .dvx-alerta { display: flex; align-items: center; gap: 8px; margin: 0 0 16px; padding: 9px 11px; border-radius: 12px; text-align: left; font-size: 12.5px; font-weight: 600;
        color: #fecaca; background: rgba(239, 68, 68, .1); border: 1px solid rgba(248, 113, 113, .35); }
    .dvx-alerta svg { flex: none; width: 17px; height: 17px; color: #f87171; }
    .dvx-bts { display: flex; gap: 9px; }
    .dvx-bts button { flex: 1; padding: 13px 10px; border-radius: 13px; font-size: 15px; font-weight: 900; cursor: pointer; border: 1px solid transparent; }
    .dvx-nao { color: #e9d5ff; background: rgba(168, 85, 247, .1); border-color: rgba(192, 132, 252, .45) !important; }
    .dvx-sim { color: #fff; background: linear-gradient(135deg, #ef4444, #b91c1c); box-shadow: 0 6px 18px rgba(239, 68, 68, .4); }
    .dvx-sim:active, .dvx-nao:active { transform: scale(.97); }
    /* como o bot liga (no Terminal) */
    .dvl { margin: 0 0 14px; border-radius: 16px; overflow: hidden; background: rgba(18, 8, 34, .78); border: 1px solid rgba(192, 132, 252, .3); font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; }
    .dvl-cab { display: flex; align-items: center; gap: 10px; width: 100%; padding: 11px 13px; border: 0; background: none; color: #fff; cursor: pointer; text-align: left; }
    .dvl-cab > svg { flex: none; width: 20px; height: 20px; color: #e879f9; }
    .dvl-cab b { display: block; font-size: 14px; font-weight: 800; }
    .dvl-cab small { display: block; font-size: 12px; color: #b9a6dd; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvl-cab small code { font: 700 12px ui-monospace, Menlo, Consolas, monospace; color: #a5f3fc; }
    .dvl-cab > span { flex: 1; min-width: 0; }
    .dvl-cab i { flex: none; width: 28px; height: 28px; border-radius: 9px; display: grid; place-items: center; background: rgba(168, 85, 247, .18); transition: transform .2s; }
    .dvl-cab i svg { width: 15px; height: 15px; color: #e9d5ff; }
    .dvl.aberto .dvl-cab i { transform: rotate(180deg); }
    .dvl-corpo { display: none; padding: 2px 13px 14px; }
    .dvl.aberto .dvl-corpo { display: block; }
    .dvl-rot { display: block; margin: 10px 0 6px; font-size: 12.5px; font-weight: 800; color: #e9d5ff; }
    .dvl-rot small { font-weight: 600; color: #a993cf; }
    .dvl-in { width: 100%; height: 40px; padding: 0 12px; border-radius: 11px; font: 600 13.5px ui-monospace, Menlo, Consolas, monospace; color: #fff; background: rgba(0, 0, 0, .45); border: 1.5px solid rgba(192, 132, 252, .3); outline: none; box-sizing: border-box; }
    .dvl-in:focus { border-color: #e879f9; }
    .dvl-in::placeholder { color: #75659a; font-family: system-ui, sans-serif; font-weight: 500; }
    .dvl-cmd { display: flex; align-items: center; gap: 7px; margin-bottom: 7px; }
    .dvl-cmd em { flex: none; width: 24px; height: 24px; border-radius: 7px; display: grid; place-items: center; font-style: normal; font-size: 12px; font-weight: 900; color: #fff; background: linear-gradient(135deg, #a855f7, #e879f9); }
    .dvl-cmd button { flex: none; width: 34px; height: 34px; border-radius: 10px; border: 1px solid rgba(248, 113, 113, .4); background: rgba(239, 68, 68, .15); color: #fecaca; cursor: pointer; font-size: 18px; line-height: 1; }
    .dvl-add { padding: 7px 12px; border-radius: 10px; border: 1.5px dashed rgba(232, 121, 249, .5); background: none; color: #f5d0fe; font-size: 12.5px; font-weight: 800; cursor: pointer; }
    .dvl-ex { display: flex; flex-wrap: wrap; gap: 6px; margin: 9px 0 0; }
    .dvl-ex button { padding: 4px 10px; border-radius: 99px; border: 1px solid rgba(103, 232, 249, .3); background: rgba(8, 47, 73, .45); color: #a5f3fc; font: 700 11.5px ui-monospace, Menlo, Consolas, monospace; cursor: pointer; }
    .dvl-dica { margin: 10px 0 0; font-size: 12px; line-height: 1.45; color: #b9a6dd; }
    .dvl-dica b { color: #fff; }
    .dvl-bts { display: flex; gap: 8px; margin-top: 12px; }
    .dvl-bts button { flex: 1; height: 42px; border-radius: 12px; font-size: 14px; font-weight: 900; cursor: pointer; border: 1px solid transparent; }
    .dvl-pad { color: #e9d5ff; background: rgba(168, 85, 247, .1); border-color: rgba(192, 132, 252, .45) !important; }
    .dvl-salva { color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 6px 16px rgba(168, 85, 247, .35); }
    .dvl-salva:disabled { opacity: .6; }
    .dvl-msg { margin-top: 9px; padding: 8px 11px; border-radius: 10px; font-size: 12.5px; font-weight: 700; display: none; }
    .dvl-msg.ok { display: block; color: #bbf7d0; background: rgba(34, 197, 94, .12); border: 1px solid rgba(74, 222, 128, .4); }
    .dvl-msg.erro { display: block; color: #fecaca; background: rgba(239, 68, 68, .12); border: 1px solid rgba(248, 113, 113, .4); }`;
    const st = document.createElement('style'); st.textContent = css; document.head.appendChild(st);

    const SVG = (d) => `<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">${d}</svg>`;
    const LIXO = `<svg viewBox="0 0 48 48" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round">
        <g class="dvx-tampa"><path d="M9 13h30"/><path d="M19 13V9.5A1.5 1.5 0 0 1 20.5 8h7A1.5 1.5 0 0 1 29 9.5V13"/></g>
        <path d="M12.5 13.5 14.6 38a3 3 0 0 0 3 2.8h12.8a3 3 0 0 0 3-2.8l2.1-24.5"/>
        <path d="M20 20v13M28 20v13" opacity=".75"/></svg>`;
    const ARQ = SVG('<path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6"/>');
    const PASTA = SVG('<path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>');
    const ALERTA = SVG('<path d="M12 9v4M12 17h.01"/><path d="M10.3 3.9 1.8 18a2 2 0 0 0 1.7 3h17a2 2 0 0 0 1.7-3L13.7 3.9a2 2 0 0 0-3.4 0z"/>');
    const esc = (s) => String(s).replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

    // largura do menu lateral, pra o aviso ficar só em cima dos arquivos
    function larguraMenu() {
        const a = document.querySelector('a[href^="/server/"][href$="/files"]');
        const m = a && a.parentElement; if (!m) return 0;
        const r = m.getBoundingClientRect();
        return r.left < 40 && r.width < window.innerWidth * 0.5 ? Math.round(r.right) : 0;
    }

    // ---------- aviso de apagar ----------
    function trocarAviso(tit) {
        const txt = (tit.textContent || '').trim();
        if (!/^Delete (Files|File|Directory)$/.test(txt)) return;
        let painel = tit, cont = null;
        while (painel && painel.parentElement) {
            const avo = painel.parentElement.parentElement;
            if (avo && /\bfixed\b/.test(avo.className) && /\binset-0\b/.test(avo.className)) { cont = painel.parentElement; break; }
            painel = painel.parentElement;
        }
        if (!cont || painel.classList.contains('dvx-painel')) return;

        const btns = [...painel.querySelectorAll('button')];
        const sim = btns.find(b => (b.textContent || '').trim() === 'Delete');
        const nao = btns.find(b => (b.textContent || '').trim() === 'Cancel');
        if (!sim) return;

        let nomes = [], pasta = txt === 'Delete Directory';
        const lis = [...painel.querySelectorAll('li')].map(l => l.textContent.trim());
        let resto = 0;
        if (txt === 'Delete Files') {
            lis.forEach(t => { const m = t.match(/^and (\d+) others$/); if (m) resto = +m[1]; else nomes.push(t); });
        } else {
            const b = painel.querySelector('span.font-semibold'); if (b) nomes = [b.textContent.trim()];
        }
        const total = nomes.length + resto;
        const titulo = txt === 'Delete Files' ? (total === 1 ? 'Apagar este arquivo?' : `Apagar ${total} itens?`) : (pasta ? 'Apagar esta pasta?' : 'Apagar este arquivo?');
        const frase = total === 1 || txt !== 'Delete Files'
            ? (pasta ? 'Tem certeza que quer apagar esta pasta e tudo que tem dentro dela?' : 'Tem certeza que quer apagar este arquivo?')
            : 'Tem certeza que quer apagar tudo isso aqui?';
        const icone = (n) => (pasta || !/\.[A-Za-z0-9]{1,6}$/.test(n)) ? PASTA : ARQ;

        const esq = larguraMenu();
        cont.classList.add('dvx-cont'); cont.style.setProperty('--dvx-esq', esq + 'px');
        painel.style.setProperty('--dvx-esq', esq + 'px');
        const fundo = cont.parentElement && cont.parentElement.previousElementSibling;
        if (fundo && /\binset-0\b/.test(fundo.className)) fundo.classList.add('dvx-fundo');
        painel.classList.add('dvx-painel');

        const cx = document.createElement('div'); cx.className = 'dvx-cx';
        cx.innerHTML = `
            <div class="dvx-ico">${LIXO}</div>
            <h3>${titulo}</h3>
            <p>${frase}</p>
            <div class="dvx-lst">${nomes.map(n => `<div class="dvx-it">${icone(n)}<span>${esc(n)}</span></div>`).join('')}${resto ? `<div class="dvx-mais">e mais ${resto} ${resto === 1 ? 'item' : 'itens'}</div>` : ''}</div>
            <div class="dvx-alerta">${ALERTA}<span>Não dá pra desfazer. ${total === 1 && !pasta ? 'O arquivo some' : 'Tudo some'} pra sempre.</span></div>
            <div class="dvx-bts"><button type="button" class="dvx-nao">Cancelar</button><button type="button" class="dvx-sim">Apagar</button></div>`;
        cx.querySelector('.dvx-nao').onclick = () => (nao ? nao.click() : document.dispatchEvent(new KeyboardEvent('keydown', { key: 'Escape' })));
        cx.querySelector('.dvx-sim').onclick = () => sim.click();
        painel.appendChild(cx);
        setTimeout(() => cx.querySelector('.dvx-nao').focus(), 30);
    }

    // ---------- hora dos arquivos ----------
    const dois = (n) => String(n).padStart(2, '0');
    function quando(d) {
        const s = Math.max(0, (Date.now() - d.getTime()) / 1000);
        const hoje = new Date(); hoje.setHours(0, 0, 0, 0);
        const ontem = new Date(hoje.getTime() - 864e5);
        const hora = `${dois(d.getHours())}:${dois(d.getMinutes())}`;
        if (s < 60) return 'agora';
        if (s < 3600) return `${Math.floor(s / 60)} min`;
        if (d >= hoje) return `hoje ${hora}`;
        if (d >= ontem) return `ontem ${hora}`;
        if (s < 7 * 86400) return `${Math.floor(s / 86400)} dias`;
        return `${dois(d.getDate())}/${dois(d.getMonth() + 1)}${d.getFullYear() !== new Date().getFullYear() ? '/' + String(d.getFullYear()).slice(2) : ''}`;
    }
    const DATA = /\d{4} \d{2}:\d{2}:\d{2} GMT/;
    function horas() {
        document.querySelectorAll('div:has(> label > input[name="selectedFiles"]) [title]').forEach(el => {
            const t = el.getAttribute('title');
            if (!DATA.test(t)) return;
            const d = new Date(t); if (isNaN(d)) return;
            el.classList.add('dvt-orig');
            let b = el.nextElementSibling;
            if (!b || !b.classList.contains('dvt')) { b = document.createElement('span'); b.className = 'dvt'; el.after(b); }
            const txt = quando(d), novo = Date.now() - d.getTime() < 10 * 60000;
            if (b.textContent !== txt) b.textContent = txt;
            b.classList.toggle('novo', novo);
            const tit = `Chegou ou mudou em ${dois(d.getDate())}/${dois(d.getMonth() + 1)}/${d.getFullYear()} às ${dois(d.getHours())}:${dois(d.getMinutes())}`;
            if (b.title !== tit) b.title = tit;
        });
    }


    // ---------- como o bot liga (cartão no Terminal) ----------
    const xsrf = () => decodeURIComponent((document.cookie.match(/(?:^|;\s*)XSRF-TOKEN=([^;]+)/) || [])[1] || '');
    const cab = () => ({ 'Accept': 'application/json', 'Content-Type': 'application/json', 'X-Requested-With': 'XMLHttpRequest', 'X-XSRF-TOKEN': xsrf() });
    const SETA = SVG('<path d="m6 9 6 6 6-6"/>');
    const TERM = SVG('<rect x="2" y="3" width="20" height="18" rx="2"/><path d="M6 9l4 3-4 3M12 15h6"/>');
    let dvlServidor = null, dvlDados = null, dvlCarregando = false;

    async function dvlCarregar(id) {
        dvlCarregando = true;
        try {
            const r = await fetch(`/api/client/servers/${id}/startup`, { credentials: 'same-origin', headers: cab() });
            const j = await r.json();
            const vars = {}; (j.data || []).forEach(v => { vars[v.attributes.env_variable] = v.attributes; });
            dvlDados = { id, vars };
        } catch (e) { dvlDados = { id, vars: {} }; }
        dvlCarregando = false;
        dvlMontar();
    }

    function dvlResumo(d) {
        const c = (d.vars.COMANDO_INICIAR || {}).server_value || '';
        if (c) return `liga com <code>${esc(c.split(' && ').join(' → '))}</code>`;
        const a = d.vars.BOT_JS_FILE || d.vars.PY_FILE;
        const arq = a ? (a.server_value || a.default_value || '') : '';
        return arq ? `jeito padrão • <code>${esc(arq)}</code>` : 'jeito padrão';
    }

    function dvlMontar() {
        const m = location.pathname.match(/^\/server\/([a-z0-9]{8})\/?$/);
        const velho = document.querySelector('.dvl');
        if (!m) { if (velho) velho.remove(); return; }
        if (!dvlDados || dvlDados.id !== m[1]) { if (!dvlCarregando) dvlCarregar(m[1]); return; }
        const d = dvlDados, cmdVar = d.vars.COMANDO_INICIAR;
        if (!cmdVar || !cmdVar.is_editable) { if (velho) velho.remove(); return; }
        const pb = document.querySelector('div.space-x-2:has(> button + button + button)');
        const linha = pb && pb.parentElement && pb.parentElement.parentElement;
        if (!linha) return;
        if (velho && velho.previousElementSibling === linha) return;
        if (velho) velho.remove();

        const arqVar = d.vars.BOT_JS_FILE ? 'BOT_JS_FILE' : (d.vars.PY_FILE ? 'PY_FILE' : null);
        const arqA = arqVar ? d.vars[arqVar] : null;
        const py = arqVar === 'PY_FILE';
        const exemplos = py ? ['python main.py', 'python bot.py', 'python3 -m bot'] : ['npm start', 'node index.js', 'npm run dev', 'npm run build'];
        let cmds = (cmdVar.server_value || '').split(' && ').map(x => x.trim()).filter(Boolean);

        const el = document.createElement('div'); el.className = 'dvl';
        el.innerHTML = `
            <button type="button" class="dvl-cab">${TERM}<span><b>Como seu bot liga</b><small>${dvlResumo(d)}</small></span><i>${SETA}</i></button>
            <div class="dvl-corpo">
                ${arqA && arqA.is_editable ? `<label class="dvl-rot">Arquivo principal <small>(o que liga o bot)</small></label>
                <input class="dvl-in dvl-arq" value="${esc(arqA.server_value || '')}" placeholder="${esc(arqA.default_value || (py ? 'main.py' : 'index.js'))}" autocomplete="off" spellcheck="false">` : ''}
                <label class="dvl-rot">Comandos pra ligar <small>(opcional)</small></label>
                <div class="dvl-lista"></div>
                <button type="button" class="dvl-add">+ Adicionar comando</button>
                <div class="dvl-ex">${exemplos.map(x => `<button type="button" data-c="${esc(x)}">${esc(x)}</button>`).join('')}</div>
                <p class="dvl-dica">Vazio = liga do <b>jeito padrão</b>${arqA ? ', pelo arquivo principal' : ''}. Se colocar comandos, eles rodam <b>em ordem</b>, um depois do outro.</p>
                <div class="dvl-bts"><button type="button" class="dvl-pad">Voltar ao padrão</button><button type="button" class="dvl-salva">Salvar</button></div>
                <div class="dvl-msg"></div>
            </div>`;
        const lista = el.querySelector('.dvl-lista');
        const ler = () => [...lista.querySelectorAll('input')].map(i => i.value.trim()).filter(Boolean);
        const desenhar = () => {
            if (!cmds.length) cmds = [''];
            lista.innerHTML = cmds.map((c, i) => `<div class="dvl-cmd"><em>${i + 1}</em><input class="dvl-in" value="${esc(c)}" placeholder="${i === 0 ? 'Ex: ' + exemplos[0] : 'Ex: ' + (exemplos[1] || '')}" autocomplete="off" spellcheck="false">${cmds.length > 1 ? '<button type="button" title="Tirar">×</button>' : ''}</div>`).join('');
            lista.querySelectorAll('.dvl-cmd button').forEach((b, i) => b.onclick = () => { cmds = ler(); cmds.splice(i, 1); desenhar(); });
        };
        desenhar();
        el.querySelector('.dvl-cab').onclick = () => el.classList.toggle('aberto');
        el.querySelector('.dvl-add').onclick = () => { cmds = ler(); cmds.push(''); desenhar(); lista.querySelector('.dvl-cmd:last-child input').focus(); };
        el.querySelectorAll('.dvl-ex button').forEach(b => b.onclick = () => {
            cmds = ler(); const vazio = lista.querySelectorAll('input'); 
            if (cmds.length < vazio.length) { cmds.push(b.dataset.c); } else { cmds.push(b.dataset.c); }
            desenhar();
        });
        const msg = (t, ok) => { const m = el.querySelector('.dvl-msg'); m.className = 'dvl-msg ' + (ok ? 'ok' : 'erro'); m.textContent = t; };
        const salvar = async (cmdTxt, arqTxt) => {
            const bt = el.querySelector('.dvl-salva'); bt.disabled = true; bt.textContent = 'Salvando...';
            try {
                const put = async (key, value) => {
                    const r = await fetch(`/api/client/servers/${d.id}/startup/variable`, { method: 'PUT', credentials: 'same-origin', headers: cab(), body: JSON.stringify({ key, value }) });
                    if (!r.ok) { let e = ''; try { e = (await r.json()).errors[0].detail; } catch (x) {} throw new Error(e || 'Não deu pra salvar.'); }
                };
                await put('COMANDO_INICIAR', cmdTxt);
                d.vars.COMANDO_INICIAR.server_value = cmdTxt;
                if (arqVar && arqA && arqA.is_editable && arqTxt !== null && arqTxt !== (arqA.server_value || '')) {
                    await put(arqVar, arqTxt); arqA.server_value = arqTxt;
                }
                el.querySelector('.dvl-cab small').innerHTML = dvlResumo(d);
                msg('Salvo! Toque em Reiniciar pra ligar do jeito novo.', true);
            } catch (e) { msg(e.message, false); }
            bt.disabled = false; bt.textContent = 'Salvar';
        };
        el.querySelector('.dvl-salva').onclick = () => {
            const c = ler(); const t = c.join(' && ');
            if (t.length > 500) return msg('Os comandos passaram de 500 letras. Diminua um pouco.', false);
            const a = el.querySelector('.dvl-arq');
            salvar(t, a ? a.value.trim() : null);
        };
        el.querySelector('.dvl-pad').onclick = () => { cmds = []; desenhar(); const a = el.querySelector('.dvl-arq'); salvar('', a ? a.value.trim() : null); };
        linha.after(el);
    }

    let fila = false;
    const rodar = () => {
        if (fila) return; fila = true;
        requestAnimationFrame(() => {
            fila = false;
            document.querySelectorAll('[id^="headlessui-dialog-title"], h2, h3').forEach(trocarAviso);
            horas();
            dvlMontar();
        });
    };
    new MutationObserver(rodar).observe(document.body, { childList: true, subtree: true });
    setInterval(horas, 30000);
    rodar();
})();
FIMDVCL
R=$(cd $P && php $T/comando-ajuste.php 2>&1 | tail -1)
W="$P/resources/views/templates/wrapper.blade.php"; V=$(date +%s)
if grep -q "dvcl-arquivos.js" "$W"; then sed -i "s|dvcl-arquivos.js?v=[0-9]*|dvcl-arquivos.js?v=$V|" "$W"; else sed -i "s|</body>|    <script src=\"/dvcl-arquivos.js?v=$V\" defer></script>\n    </body>|" "$W"; fi
chown www-data:www-data "$P/public/dvcl-arquivos.js" "$W"; chown -R www-data:www-data "$P/storage" "$P/bootstrap/cache"
(cd "$P" && php artisan view:clear >/dev/null 2>&1; php artisan cache:clear >/dev/null 2>&1); rm -rf $T
if [[ "$R" == COMANDO_OK* ]]; then
  echo -e "\033[1;32m[✔]\033[0m Pronto! No Terminal de cada servidor agora tem \"Como seu bot liga\". ($R)"
else
  echo -e "\033[1;33m[!]\033[0m O cartão foi instalado, mas os tipos de servidor não atualizaram: $R"
fi
