#!/usr/bin/env bash
# DVCLhost - botão "📦 Zipar" no gerenciador de arquivos: marca tudo, dá um nome e baixa um .zip só
P=/var/www/pterodactyl; T=/tmp/dvcl-zip; mkdir -p $T
[[ -d "$P/public" ]] || { echo "Painel da DVCLhost não encontrado nesta VPS."; exit 1; }
cat > $T/dvcl-zipar <<'FIMDVCL'
#!/bin/bash
# DVCLhost - cria NOME/NOME.zip com os arquivos marcados, dentro da pasta do servidor. Uso: dvcl-zipar UUID RAIZ NOME ARQ...
UUID="$1"; RAIZ="$2"; NOME="$3"; shift 3
erro() { echo "$1" >&2; exit 1; }
[[ "$UUID" =~ ^[0-9a-f-]{36}$ ]] || erro "Servidor inválido."
BASE="/var/lib/pterodactyl/volumes/$UUID"
[ -d "$BASE" ] || erro "Pasta do servidor não encontrada."
[[ "$NOME" =~ ^[A-Za-z0-9][A-Za-z0-9\ ._-]{0,59}$ ]] || erro "Nome inválido: use letras, números, espaço, ponto, - ou _."
[ "$#" -ge 1 ] || erro "Nenhum arquivo marcado."
DIR=$(realpath -m "$BASE/${RAIZ#/}")
[[ "$DIR" == "$BASE" || "$DIR" == "$BASE"/* ]] || erro "Pasta inválida."
[ -d "$DIR" ] && [ ! -L "$DIR" ] || erro "Pasta não encontrada."
for f in "$@"; do
  [[ "$f" != */* && "$f" != "." && "$f" != ".." && -n "$f" ]] || erro "Arquivo inválido: $f"
  [ -e "$DIR/$f" ] || [ -L "$DIR/$f" ] || erro "Arquivo não existe: $f"
done
DONO=$(stat -c %U "$BASE")
[ -L "$DIR/$NOME" ] && erro "Já existe um atalho com esse nome."
cd "$DIR" || erro "Pasta inválida."
runuser -u "$DONO" -- mkdir -p -- "$NOME" || erro "Não deu pra criar a pasta."
runuser -u "$DONO" -- rm -f -- "$NOME/$NOME.zip"
EXC=(); for f in "$@"; do [ "$f" = "$NOME" ] && EXC=(-x "$NOME/*"); done
runuser -u "$DONO" -- zip -r -q -y "$NOME/$NOME.zip" "$@" "${EXC[@]}" || erro "Não deu pra zipar (pode ter faltado espaço)."
stat -c %s "$NOME/$NOME.zip"
FIMDVCL
cat > $T/DvclZipController.php <<'FIMDVCL'
<?php

namespace Pterodactyl\Http\Controllers\Api\Client\Servers;

use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Pterodactyl\Models\Server;
use Pterodactyl\Models\Permission;
use Symfony\Component\Process\Process;
use Pterodactyl\Http\Controllers\Api\Client\ClientApiController;

// DVCLhost: marca os arquivos, dá um nome e vira NOME/NOME.zip pra baixar de uma vez
class DvclZipController extends ClientApiController
{
    public function zipar(Request $request, Server $server): JsonResponse
    {
        $user = $request->user();
        if (!$user->can(Permission::ACTION_FILE_ARCHIVE, $server) || !$user->can(Permission::ACTION_FILE_CREATE, $server)) {
            return new JsonResponse(['erro' => 'Você não tem permissão pra zipar arquivos neste servidor.'], 403);
        }
        $dados = $request->validate([
            'root' => 'required|string|max:1000',
            'files' => 'required|array|min:1|max:2000',
            'files.*' => 'required|string|max:255',
            'nome' => ['required', 'string', 'max:60', 'regex:/^[A-Za-z0-9][A-Za-z0-9 ._-]*$/'],
        ]);
        foreach ($dados['files'] as $f) {
            if ($f === '.' || $f === '..' || str_contains($f, '/')) {
                return new JsonResponse(['erro' => 'Nome de arquivo inválido.'], 422);
            }
        }

        $proc = new Process(array_merge(
            ['sudo', '-n', '/usr/local/bin/dvcl-zipar', $server->uuid, $dados['root'], $dados['nome']],
            $dados['files']
        ));
        $proc->setTimeout(900);
        $proc->run();
        if (!$proc->isSuccessful()) {
            $msg = trim($proc->getErrorOutput()) ?: 'Não deu pra zipar agora.';
            return new JsonResponse(['erro' => mb_substr($msg, 0, 300)], 422);
        }

        $raiz = rtrim($dados['root'], '/');
        return new JsonResponse([
            'arquivo' => $raiz . '/' . $dados['nome'] . '/' . $dados['nome'] . '.zip',
            'tamanho' => (int) trim($proc->getOutput()),
        ]);
    }
}
FIMDVCL
cat > $T/rota.php <<'FIMDVCL'

// DVCLhost: zipar os arquivos marcados (NOME/NOME.zip)
Route::group([
    'prefix' => '/servers/{server}',
    'middleware' => [ServerSubject::class, AuthenticateServerAccess::class, ResourceBelongsToServer::class],
], function () {
    Route::post('/files/dvcl-zip', [Client\Servers\DvclZipController::class, 'zipar']);
});
FIMDVCL
cat > $T/dvcl-zip.js <<'FIMDVCL'
/* DVCLhost — botão "📦 Zipar": marca os arquivos, dá um nome e baixa tudo num .zip */
(function () {
    if (window.__dvclZip) return; window.__dvclZip = true;

    const css = `
    .dvz-bt{display:inline-flex;align-items:center;gap:6px;padding:9px 16px;border:0;border-radius:8px;font-weight:800;font-size:14px;color:#fff;cursor:pointer;
      background:linear-gradient(90deg,#7c3aed,#c026d3);box-shadow:0 4px 16px rgba(192,38,211,.5);white-space:nowrap}
    .dvz-fundo{position:fixed;inset:0;z-index:2147483600;display:flex;align-items:center;justify-content:center;padding:16px;background:rgba(5,1,11,.75)}
    .dvz-cx{width:100%;max-width:420px;border-radius:20px;padding:22px 20px;text-align:center;color:#f3e8ff;font-family:system-ui,-apple-system,"Segoe UI",Roboto,sans-serif;
      background:linear-gradient(180deg,#1e0c36,#0c0518);border:1px solid rgba(232,121,249,.6);box-shadow:0 0 40px rgba(168,85,247,.45)}
    .dvz-cx .i{font-size:44px;line-height:1}
    .dvz-cx h3{margin:8px 0 4px;font-size:20px;font-weight:900;color:#fff}
    .dvz-cx p{margin:0 0 14px;color:#c4b5fd;font-size:14px}
    .dvz-cx input{width:100%;box-sizing:border-box;padding:13px 14px;border-radius:12px;font-size:16px;color:#fff;background:#07030f;border:1px solid rgba(192,132,252,.6);outline:0}
    .dvz-cx input:focus{border-color:#e879f9;box-shadow:0 0 0 3px rgba(232,121,249,.25)}
    .dvz-cx small{display:block;margin-top:8px;color:#a993cf;font-size:12px;text-align:left}
    .dvz-cx .lst{max-height:96px;overflow:auto;margin:0 0 12px;padding:8px 10px;border-radius:10px;background:rgba(7,3,15,.6);text-align:left;font:12px/1.5 monospace;color:#d8c7f5}
    .dvz-bts{display:flex;gap:8px;margin-top:16px}
    .dvz-bts button{flex:1;padding:13px;border-radius:12px;font-weight:900;font-size:15px;cursor:pointer;border:1px solid transparent}
    .dvz-ok{color:#fff;background:linear-gradient(90deg,#7c3aed,#c026d3)}
    .dvz-no{color:#e9d5ff;background:transparent;border-color:rgba(192,132,252,.5)!important}
    .dvz-erro{color:#fecaca;font-size:13px;margin-top:10px;display:none}
    .dvz-roda{width:42px;height:42px;margin:6px auto 10px;border-radius:50%;border:4px solid rgba(232,121,249,.2);border-top-color:#e879f9;animation:dvzg .9s linear infinite}
    @keyframes dvzg{to{transform:rotate(360deg)}}`;
    const st = document.createElement('style'); st.textContent = css; document.head.appendChild(st);

    const servidor = () => (location.pathname.match(/^\/server\/([^/]+)/) || [])[1];
    const pasta = () => { const h = decodeURIComponent((location.hash || '').replace(/^#/, '')); return h ? (h.startsWith('/') ? h : '/' + h) : '/'; };
    const marcados = () => [...document.querySelectorAll('input[type="checkbox"][name="selectedFiles"]:checked')].map(i => i.value).filter(Boolean);
    const xsrf = () => decodeURIComponent((document.cookie.match(/(?:^|;\s*)XSRF-TOKEN=([^;]+)/) || [])[1] || '');
    const cab = () => ({ 'Accept': 'application/json', 'Content-Type': 'application/json', 'X-Requested-With': 'XMLHttpRequest', 'X-XSRF-TOKEN': xsrf() });
    const tam = (b) => b > 1048576 ? (b / 1048576).toFixed(1).replace('.', ',') + ' MB' : Math.max(1, Math.round(b / 1024)) + ' KB';
    const esc = (s) => s.replace(/[&<>"]/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c]));

    function janela(html) {
        fechar();
        const f = document.createElement('div'); f.className = 'dvz-fundo'; f.id = 'dvzFundo';
        f.innerHTML = '<div class="dvz-cx">' + html + '</div>';
        f.addEventListener('click', e => { if (e.target === f) fechar(); });
        document.body.appendChild(f); return f;
    }
    function fechar() { const f = document.getElementById('dvzFundo'); if (f) f.remove(); }

    function abrir() {
        const arqs = marcados(), id = servidor();
        if (!id || !arqs.length) return;
        const sugestao = (arqs.length === 1 ? arqs[0].replace(/\.[^.]+$/, '') : 'meus-arquivos').replace(/[^A-Za-z0-9 ._-]/g, '').slice(0, 40) || 'meus-arquivos';
        const f = janela(`
            <div class="i">📦</div><h3>Zipar ${arqs.length} ${arqs.length === 1 ? 'item' : 'itens'}</h3>
            <p>Vai virar um <b>.zip</b> dentro de uma pasta nova, pronto pra baixar de uma vez.</p>
            <div class="lst">${arqs.slice(0, 30).map(a => '• ' + esc(a)).join('<br>')}${arqs.length > 30 ? '<br>… e mais ' + (arqs.length - 30) : ''}</div>
            <input id="dvzNome" maxlength="60" value="${esc(sugestao)}" placeholder="Nome da pasta e do zip" autocomplete="off">
            <small>Use letras, números, espaço, ponto, - ou _</small>
            <div class="dvz-erro" id="dvzErro"></div>
            <div class="dvz-bts"><button class="dvz-no" id="dvzNao">Cancelar</button><button class="dvz-ok" id="dvzSim">📦 Zipar</button></div>`);
        const inp = f.querySelector('#dvzNome'); inp.focus(); inp.select();
        f.querySelector('#dvzNao').onclick = fechar;
        const ir = () => zipar(id, arqs, inp.value.trim(), f);
        f.querySelector('#dvzSim').onclick = ir;
        inp.addEventListener('keydown', e => { if (e.key === 'Enter') ir(); });
    }

    async function zipar(id, arqs, nome, f) {
        const er = f.querySelector('#dvzErro');
        if (!/^[A-Za-z0-9][A-Za-z0-9 ._-]{0,59}$/.test(nome)) { er.textContent = 'Nome inválido. Comece com letra ou número e use só letras, números, espaço, ponto, - ou _.'; er.style.display = 'block'; return; }
        janela('<div class="dvz-roda"></div><h3>Zipando...</h3><p>Isso pode levar um tempinho se tiver muita coisa (tipo node_modules).</p>');
        try {
            const r = await fetch(`/api/client/servers/${id}/files/dvcl-zip`, { method: 'POST', credentials: 'same-origin', headers: cab(), body: JSON.stringify({ root: pasta(), files: arqs, nome }) });
            const d = await r.json().catch(() => ({}));
            if (!r.ok) throw new Error(d.erro || (d.errors && Object.values(d.errors)[0]) || (d.message) || 'Não deu pra zipar agora.');
            const g = janela(`
                <div class="i">✅</div><h3>Zip pronto!</h3>
                <p><b>${esc(nome)}/${esc(nome)}.zip</b><br>${tam(d.tamanho || 0)}</p>
                <div class="dvz-bts"><button class="dvz-no" id="dvzFim">Fechar</button><button class="dvz-ok" id="dvzBaixar">⬇️ Baixar agora</button></div>`);
            g.querySelector('#dvzFim').onclick = () => { fechar(); location.reload(); };
            g.querySelector('#dvzBaixar').onclick = async () => {
                try {
                    const u = await fetch(`/api/client/servers/${id}/files/download?file=${encodeURIComponent(d.arquivo)}`, { credentials: 'same-origin', headers: cab() });
                    const j = await u.json();
                    if (j && j.attributes && j.attributes.url) { location.href = j.attributes.url; setTimeout(() => location.reload(), 2500); }
                    else throw 0;
                } catch (e) { alert('Não deu pra baixar. O zip está na pasta "' + nome + '".'); }
            };
        } catch (e) {
            janela(`<div class="i">⚠️</div><h3>Não deu pra zipar</h3><p>${esc(String(e.message || e))}</p><div class="dvz-bts"><button class="dvz-ok" id="dvzOk">Entendi</button></div>`)
                .querySelector('#dvzOk').onclick = fechar;
        }
    }

    // coloca o botão na barra que aparece quando marca arquivos (do lado de Move/Archive/Delete)
    function colocar() {
        if (!/\/server\/[^/]+\/files/.test(location.pathname)) return;
        document.querySelectorAll('button').forEach(b => {
            if (b.textContent.trim() !== 'Archive') return;
            const barra = b.parentElement;
            if (!barra || barra.querySelector('.dvz-bt')) return;
            const z = document.createElement('button'); z.type = 'button'; z.className = 'dvz-bt'; z.textContent = '📦 Zipar';
            z.addEventListener('click', e => { e.preventDefault(); e.stopPropagation(); abrir(); });
            b.insertAdjacentElement('afterend', z);
        });
    }
    let agendado = false;
    new MutationObserver(() => {
        if (agendado || !/\/server\/[^/]+\/files/.test(location.pathname)) return;
        agendado = true; requestAnimationFrame(() => { agendado = false; colocar(); });
    }).observe(document.documentElement, { childList: true, subtree: true });
    colocar();
})();
FIMDVCL
cat > $T/instalar-zip.sh <<'FIMDVCL'
# DVCLhost - instala o botão "📦 Zipar" no gerenciador de arquivos. Uso: bash instalar-zip.sh PASTA_DOS_ARQUIVOS /var/www/pterodactyl
Z="$1"; P="$2"
command -v zip >/dev/null 2>&1 || { apt-get install -y zip >/dev/null 2>&1 || (apt-get update -y >/dev/null 2>&1 && apt-get install -y zip >/dev/null 2>&1); }
install -m 755 -o root -g root "$Z/dvcl-zipar" /usr/local/bin/dvcl-zipar
echo 'www-data ALL=(root) NOPASSWD: /usr/local/bin/dvcl-zipar' > /etc/sudoers.d/dvcl-zipar
chmod 440 /etc/sudoers.d/dvcl-zipar
visudo -cf /etc/sudoers.d/dvcl-zipar >/dev/null || rm -f /etc/sudoers.d/dvcl-zipar
cp "$Z/DvclZipController.php" "$P/app/Http/Controllers/Api/Client/Servers/DvclZipController.php"
grep -q "dvcl-zip" "$P/routes/api-client.php" || cat "$Z/rota.php" >> "$P/routes/api-client.php"
php -l "$P/routes/api-client.php" >/dev/null 2>&1 || { echo "[!] Erro na rota do zip"; }
cp "$Z/dvcl-zip.js" "$P/public/dvcl-zip.js"
W="$P/resources/views/templates/wrapper.blade.php"; V=$(date +%s)
if grep -q "dvcl-zip.js" "$W"; then sed -i "s|dvcl-zip.js?v=[0-9]*|dvcl-zip.js?v=$V|" "$W"; else sed -i "s|</body>|    <script src=\"/dvcl-zip.js?v=$V\" defer></script>\n    </body>|" "$W"; fi
chown www-data:www-data "$P/public/dvcl-zip.js" "$P/app/Http/Controllers/Api/Client/Servers/DvclZipController.php" "$P/routes/api-client.php" "$W"
(cd "$P" && php artisan route:clear >/dev/null 2>&1; php artisan view:clear >/dev/null 2>&1)
FIMDVCL
bash $T/instalar-zip.sh $T $P; rm -rf $T
echo -e "\033[1;32m[✔]\033[0m Botão 📦 Zipar ligado! Em Arquivos, marque os itens e toque em Zipar."
