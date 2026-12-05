#!/usr/bin/env bash
# DVCLhost - atualiza todo o visual: painel, loja, servidores, menu, página inicial e fundo animado
P=/var/www/pterodactyl; L=/var/www/ctrlpanel
B=https://raw.githubusercontent.com/DOCTOR-VALEYARD/DVCLhost-/main
[[ -d "$P/public" && -d "$L/themes/DVCL/views" ]] || { echo "DVCLhost não encontrada nesta VPS."; exit 1; }
echo "[•] Baixando as imagens do fundo..."
mkdir -p "$L/public/img"
curl -fsSL "$B/img/dvcl-fundo.jpg" -o "$L/public/img/dvcl-fundo.jpg" && cp "$L/public/img/dvcl-fundo.jpg" "$P/public/dvcl-fundo.jpg" || echo "[!] Não baixou o fundo (o resto continua)."
curl -fsSL "$B/img/dvcl-banner.webp" -o "$L/public/img/dvcl-banner.webp" || echo "[!] Não baixou o banner."
mkdir -p "$L/public/img/arte"; for a in bronze prata ouro diamante cofre; do curl -fsSL "$B/img/arte/dvcl-$a.webp" -o "$L/public/img/arte/dvcl-$a.webp" || echo "[!] Não baixou a medalha $a."; done
mkdir -p "$(dirname "$P/public/dvcl-painel.css")"
cat > "$P/public/dvcl-painel.css" <<'FIMDVCL'
@charset "UTF-8";
/* DVCLhost — tema do painel dos bots (Pterodactyl). As cores roxas vêm do rebuild; aqui vai o fundo e o brilho. */


#app { position: relative; z-index: 0; }
::-webkit-scrollbar { width: 8px; height: 8px; }
::-webkit-scrollbar-track { background: #0a0414; }
::-webkit-scrollbar-thumb { background: linear-gradient(#a855f7, #e879f9); border-radius: 99px; }
::selection { background: #a855f7; color: #fff; }
/* botões e caixas com brilho roxo */
button[class*="Button"], a[class*="Button"] { box-shadow: 0 0 12px rgba(168, 85, 247, .35); }
pre, .xterm, .xterm-viewport { background-color: #07030f !important; }

/* ===== Menu do servidor: do lado, em português, com emoji ===== */
div:has(> div > a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) {
    position: fixed !important; left: 0; top: 3.5rem; bottom: 0; z-index: 30;
    width: 136px !important; overflow-y: auto !important; overflow-x: hidden !important;
    background: linear-gradient(180deg, #13072a, #0a0416) !important;
    border-right: 1px solid rgba(168, 85, 247, .35);
    box-shadow: 4px 0 18px rgba(168, 85, 247, .18) !important;
}
div:has(> div > a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) ~ * { margin-left: 136px !important; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) {
    display: flex !important; flex-direction: column !important; align-items: stretch !important;
    max-width: none !important; padding: 10px 6px !important; margin: 0 !important; gap: 4px;
}
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"])::before {
    content: "MENU"; display: block; padding: 2px 8px 8px; font-size: 11px; font-weight: 800;
    letter-spacing: 2px; color: #e9d5ff; border-bottom: 1px solid rgba(168, 85, 247, .3); margin-bottom: 4px;
}
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a {
    display: flex !important; align-items: center; gap: 7px; margin: 0 !important;
    padding: 10px 8px !important; border-radius: 10px; font-size: 0 !important;
    color: #d8b4fe !important; box-shadow: none !important; white-space: nowrap; text-decoration: none !important;
}
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a::before { flex: none; width: 19px; height: 19px; background: currentColor; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a::after  { font-size: 13px; font-weight: 600; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a:hover { background: rgba(168, 85, 247, .15); color: #fff !important; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a.active {
    background: linear-gradient(90deg, #a855f7, #e879f9) !important; color: #fff !important;
    box-shadow: 0 0 14px rgba(232, 121, 249, .45) !important;
}
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a:first-of-type { order: 1; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a:first-of-type::before { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%222%22 y=%223%22 width=%2220%22 height=%2218%22 rx=%222%22/%3E%3Cpath d=%22M6 9l4 3-4 3M12 15h6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%222%22 y=%223%22 width=%2220%22 height=%2218%22 rx=%222%22/%3E%3Cpath d=%22M6 9l4 3-4 3M12 15h6%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a:first-of-type::after  { content: "Terminal"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/files"]     { order: 2; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/files"]::before     { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/files"]::after      { content: "Arquivos"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/startup"]   { order: 3; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/startup"]::before   { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M4 21v-7M4 10V3M12 21v-9M12 8V3M20 21v-5M20 12V3M1 14h6M9 8h6M17 16h6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M4 21v-7M4 10V3M12 21v-9M12 8V3M20 21v-5M20 12V3M1 14h6M9 8h6M17 16h6%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/startup"]::after    { content: "Configurar"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/backups"]   { order: 4; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/backups"]::before   { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%222%22 y=%223%22 width=%2220%22 height=%225%22 rx=%221%22/%3E%3Cpath d=%22M4 8v11a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8M10 12h4%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%222%22 y=%223%22 width=%2220%22 height=%225%22 rx=%221%22/%3E%3Cpath d=%22M4 8v11a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8M10 12h4%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/backups"]::after    { content: "Backups"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/network"]   { order: 5; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/network"]::before   { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%2210%22/%3E%3Cpath d=%22M2 12h20M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%2210%22/%3E%3Cpath d=%22M2 12h20M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/network"]::after    { content: "Portas"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/databases"] { order: 6; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/databases"]::before { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cellipse cx=%2212%22 cy=%225%22 rx=%229%22 ry=%223%22/%3E%3Cpath d=%22M21 12c0 1.66-4 3-9 3s-9-1.34-9-3%22/%3E%3Cpath d=%22M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cellipse cx=%2212%22 cy=%225%22 rx=%229%22 ry=%223%22/%3E%3Cpath d=%22M21 12c0 1.66-4 3-9 3s-9-1.34-9-3%22/%3E%3Cpath d=%22M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/databases"]::after  { content: "Bancos"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/schedules"] { order: 7; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/schedules"]::before { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%2210%22/%3E%3Cpath d=%22M12 6v6l4 2%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%2210%22/%3E%3Cpath d=%22M12 6v6l4 2%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/schedules"]::after  { content: "Agendar"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/users"]     { order: 8; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/users"]::before     { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2%22/%3E%3Ccircle cx=%229%22 cy=%227%22 r=%224%22/%3E%3Cpath d=%22M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2%22/%3E%3Ccircle cx=%229%22 cy=%227%22 r=%224%22/%3E%3Cpath d=%22M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/users"]::after      { content: "Usuários"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/settings"]  { order: 9; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/settings"]::before  { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M14.7 6.3a1 1 0 0 0 0 1.4l1.6 1.6a1 1 0 0 0 1.4 0l3.77-3.77a6 6 0 0 1-7.94 7.94l-6.91 6.91a2.12 2.12 0 0 1-3-3l6.91-6.91a6 6 0 0 1 7.94-7.94l-3.76 3.76z%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/settings"]::after   { content: "Ajustes"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/activity"]  { order: 10; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/activity"]::before  { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M22 12h-4l-3 9L9 3l-3 9H2%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M22 12h-4l-3 9L9 3l-3 9H2%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/server/"][href$="/activity"]::after   { content: "Histórico"; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/admin/"] { order: 11; margin-top: 6px !important; border-top: 1px solid rgba(168, 85, 247, .3); border-radius: 0 0 10px 10px; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/admin/"] svg { display: none; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/admin/"]::before { content: ""; -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M2 18h20l-2-11-5 4-3-6-3 6-5-4z%22/%3E%3Cpath d=%22M5 21h14%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M2 18h20l-2-11-5 4-3-6-3 6-5-4z%22/%3E%3Cpath d=%22M5 21h14%22/%3E%3C/svg%3E") center / contain no-repeat; }
div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/admin/"]::after  { content: "Admin"; }

/* ===== Celular: menu fininho (emoji em cima, nome embaixo) pra sobrar espaço ===== */
@media (max-width: 768px) {
    div:has(> div > a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) { width: 50px !important; }
    div:has(> div > a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) ~ * { margin-left: 50px !important; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) { padding: 4px 3px !important; gap: 1px; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"])::before { content: "☰"; text-align: center; padding: 0 0 4px; font-size: 13px; letter-spacing: 0; margin-bottom: 2px; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a { flex-direction: column; gap: 1px; padding: 5px 1px !important; text-align: center; border-radius: 8px; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a::before { width: 18px !important; height: 18px !important; margin: 0 auto 2px; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a::after { font-size: 7.5px !important; font-weight: 700 !important; letter-spacing: -.2px; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a[href^="/admin/"] { margin-top: 3px !important; }
}

/* ===== Celular: itens do menu juntinhos + gráficos lado a lado ===== */
@media (max-width: 768px) {
    html { -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) { justify-content: flex-start !important; height: auto !important; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a { flex: 0 0 auto !important; height: auto !important; min-height: 0 !important; justify-content: center !important; line-height: 1.15 !important; }
    div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a::before, div:has(> a[href^="/server/"][href$="/files"] ~ a[href^="/server/"][href$="/settings"]) > a::after { display: block; line-height: 1.15 !important; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) { display: grid !important; grid-template-columns: repeat(3, minmax(0, 1fr)) !important; gap: 6px !important; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) > div { min-width: 0 !important; margin: 0 !important; padding-bottom: 4px; overflow: hidden; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) > div > div:first-child { padding: 6px 8px 2px !important; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) h3 { font-size: 11px !important; line-height: 1.2 !important; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) > div > div:first-child svg { width: 9px !important; height: 9px !important; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) > div > div:last-child { margin-left: 0 !important; height: 96px !important; position: relative; }
    div:has(> div > div > canvas):has(> div > div > h3):not(:has(.xterm)) > div > div > canvas { width: 100% !important; height: 96px !important; }
}

/* ===== DVCLhost — FUNDO ANIMADO (imagem + raios + faíscas + névoa) ===== */
html { background: #05010b !important; touch-action: pan-x pan-y; -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
html body, html body.dark-mode { background: transparent !important; background-color: transparent !important; }
html body.dark-mode .content-wrapper, html body.dark-mode .main-footer, html body .wrapper { background: transparent !important; background-color: transparent !important; }
/* 1) imagem com zoom lento "respirando" */
html::before {
    content: ""; position: fixed; inset: -4%; z-index: -4; pointer-events: none;
    background: url("/dvcl-fundo.jpg") center 30% / cover no-repeat;
    animation: dvFundoZoom 45s ease-in-out infinite alternate;
    will-change: transform;
}
/* 2) escurecido pra ler (fixo, sem piscar) */
html::after {
    content: ""; position: fixed; inset: 0; z-index: -3; pointer-events: none;
    background:
        radial-gradient(ellipse 90% 55% at 50% 15%, rgba(168, 85, 247, .18), transparent 70%),
        linear-gradient(180deg, rgba(5, 1, 11, .5) 0%, rgba(5, 1, 11, .7) 45%, rgba(5, 1, 11, .85) 100%);
}
/* 3) faíscas roxas subindo */
body::before {
    content: ""; position: fixed; left: 0; right: 0; top: 0; height: 200vh; z-index: -2; pointer-events: none;
    background-image:
        radial-gradient(3px 3px at 20px 30px, #f0abfc, transparent 60%),
        radial-gradient(1.5px 1.5px at 90px 140px, #e9d5ff, transparent 60%),
        radial-gradient(3.5px 3.5px at 160px 80px, #e879f9, transparent 60%),
        radial-gradient(1.5px 1.5px at 230px 210px, #fff, transparent 60%),
        radial-gradient(2px 2px at 300px 40px, #f5d0fe, transparent 60%),
        radial-gradient(1px 1px at 60px 260px, #fff, transparent 60%),
        radial-gradient(2px 2px at 260px 300px, #a855f7, transparent 60%);
    background-size: 300px 300px;
    opacity: .95;
    animation: dvFundoFaisca 26s linear infinite;
    will-change: transform;
}
/* 4) névoa roxa andando embaixo */
body::after {
    content: ""; position: fixed; left: -50%; right: auto; top: auto; bottom: -6vh; width: 200%; height: 42vh; z-index: -1;
    pointer-events: none; opacity: .55;
    background:
        radial-gradient(ellipse 22% 60% at 15% 70%, rgba(168, 85, 247, .55), transparent 70%),
        radial-gradient(ellipse 25% 55% at 45% 80%, rgba(232, 121, 249, .35), transparent 70%),
        radial-gradient(ellipse 22% 60% at 70% 75%, rgba(124, 58, 237, .5), transparent 70%),
        radial-gradient(ellipse 20% 50% at 92% 70%, rgba(192, 132, 252, .4), transparent 70%);
    animation: dvFundoNevoa 34s ease-in-out infinite alternate;
    will-change: transform;
}
@keyframes dvFundoZoom { from { transform: scale(1); } to { transform: scale(1.04); } }
@keyframes dvFundoFaisca { from { transform: translateY(0); } to { transform: translateY(-100vh); } }
@keyframes dvFundoNevoa { from { transform: translateX(0); } to { transform: translateX(25%); } }
@media (prefers-reduced-motion: reduce) {
    html::before, html::after, body::before, body::after { animation: none !important; }
}

/* 5) EFEITOS POR CIMA DE TUDO: estrelas piscando + estrelas cadentes (não atrapalham o toque) */
#app::before {
    content: ""; position: fixed; inset: 0; z-index: 2147483000; pointer-events: none;
    background-image:
        radial-gradient(1.6px 1.6px at 12% 22%, #fff, transparent 70%),
        radial-gradient(1.2px 1.2px at 78% 12%, #f5d0fe, transparent 70%),
        radial-gradient(2px 2px at 64% 58%, #fff, transparent 70%),
        radial-gradient(1.3px 1.3px at 30% 80%, #e9d5ff, transparent 70%),
        radial-gradient(1.8px 1.8px at 90% 72%, #fff, transparent 70%),
        radial-gradient(1.2px 1.2px at 46% 38%, #f0abfc, transparent 70%),
        radial-gradient(1.5px 1.5px at 6% 62%, #fff, transparent 70%),
        radial-gradient(1.4px 1.4px at 55% 92%, #e9d5ff, transparent 70%);
    background-size: 420px 520px;
    animation: dvPisca 2.8s ease-in-out infinite alternate;
}
#app::after {
    content: ""; position: fixed; z-index: 2147483001; pointer-events: none;
    top: -30vh; left: -60vw; width: 220vw; height: 160vh;
    background-image:
        linear-gradient(90deg, transparent, rgba(255, 255, 255, .95) 92%, #fff),
        linear-gradient(90deg, transparent, rgba(240, 171, 252, .9) 92%, #fff),
        linear-gradient(90deg, transparent, rgba(233, 213, 255, .85) 92%, #fff);
    background-size: 170px 3px, 120px 3px, 140px 2px;
    background-position: 30% 18%, 48% 52%, 12% 80%;
    background-repeat: no-repeat;
    transform: rotate(28deg) translateX(-40%);
    animation: dvCadente 7s linear infinite;
    will-change: transform, opacity;
}
@keyframes dvPisca { from { opacity: .25; } to { opacity: .85; } }
@keyframes dvCadente {
    0% { transform: rotate(28deg) translateX(-40%); opacity: 0; }
    3% { opacity: 1; }
    22% { transform: rotate(28deg) translateX(30%); opacity: 1; }
    26%, 100% { transform: rotate(28deg) translateX(30%); opacity: 0; }
}
@media (prefers-reduced-motion: reduce) { #app::before, #app::after { animation: none !important; } #app::after { display: none; } }

/* ===== Botões ligar / reiniciar / parar: desenho em cima, nome embaixo ===== */
div.space-x-2:has(> button + button + button) { gap: 8px; }
div.space-x-2:has(> button + button + button) > * { margin: 0 !important; }
div.space-x-2:has(> button + button + button) > button {
    display: flex !important; flex-direction: column; align-items: center; justify-content: center; gap: 5px;
    min-height: 62px; padding: 9px 6px !important; border-radius: 14px !important; font-size: 0 !important; line-height: 1;
    border: 1px solid rgba(255, 255, 255, .14) !important; transition: transform .15s, box-shadow .2s, filter .2s;
}
div.space-x-2:has(> button + button + button) > button::before { content: ""; width: 22px; height: 22px; background: currentColor; }
div.space-x-2:has(> button + button + button) > button::after { font-size: 12.5px; font-weight: 800; letter-spacing: .6px; text-transform: uppercase; }
div.space-x-2:has(> button + button + button) > button:not(:disabled):active { transform: scale(.96); }
div.space-x-2:has(> button + button + button) > button:disabled { filter: grayscale(.55) brightness(.75); opacity: .65; }
div.space-x-2:has(> button + button + button) > button:nth-of-type(1) { background: linear-gradient(160deg, #22c55e, #15803d) !important; color: #fff !important; box-shadow: 0 6px 18px rgba(34, 197, 94, .3); }
div.space-x-2:has(> button + button + button) > button:nth-of-type(1)::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M7 4.5v15a1 1 0 0 0 1.5.86l12-7.5a1 1 0 0 0 0-1.72l-12-7.5A1 1 0 0 0 7 4.5z%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M7 4.5v15a1 1 0 0 0 1.5.86l12-7.5a1 1 0 0 0 0-1.72l-12-7.5A1 1 0 0 0 7 4.5z%22/%3E%3C/svg%3E") center / contain no-repeat; }
div.space-x-2:has(> button + button + button) > button:nth-of-type(1)::after { content: "Ligar"; }
div.space-x-2:has(> button + button + button) > button:nth-of-type(2) { background: linear-gradient(160deg, #8b5cf6, #6d28d9) !important; color: #fff !important; box-shadow: 0 6px 18px rgba(139, 92, 246, .3); }
div.space-x-2:has(> button + button + button) > button:nth-of-type(2)::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M21 12a9 9 0 1 1-2.64-6.36%22/%3E%3Cpath d=%22M21 3v6h-6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M21 12a9 9 0 1 1-2.64-6.36%22/%3E%3Cpath d=%22M21 3v6h-6%22/%3E%3C/svg%3E") center / contain no-repeat; }
div.space-x-2:has(> button + button + button) > button:nth-of-type(2)::after { content: "Reiniciar"; }
div.space-x-2:has(> button + button + button) > button:nth-of-type(3) { background: linear-gradient(160deg, #ef4444, #b91c1c) !important; color: #fff !important; box-shadow: 0 6px 18px rgba(239, 68, 68, .3); }
div.space-x-2:has(> button + button + button) > button:nth-of-type(3)::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%225%22 y=%225%22 width=%2214%22 height=%2214%22 rx=%222.5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%225%22 y=%225%22 width=%2214%22 height=%2214%22 rx=%222.5%22/%3E%3C/svg%3E") center / contain no-repeat; }
div.space-x-2:has(> button + button + button) > button:nth-of-type(3)::after { content: "Desligar"; }
FIMDVCL
mkdir -p "$(dirname "$L/public/css/dvcl-tema.css")"
cat > "$L/public/css/dvcl-tema.css" <<'FIMDVCL'
/* ==========================================================
   DVCLhost — Tema "Nagatoro" (roxo/lilás, espaço, rachadura no tempo)
   Só CSS: carrega sempre, sem imagem externa.
   ========================================================== */
:root {
    --dv-fundo: #07030f;
    --dv-fundo2: #12081f;
    --dv-card: rgba(22, 10, 40, .78);
    --dv-card2: rgba(34, 15, 60, .85);
    --dv-roxo: #a855f7;
    --dv-lilas: #c084fc;
    --dv-lilas2: #e9d5ff;
    --dv-rosa: #e879f9;
    --dv-ciano: #67e8f9;
    --dv-verde: #4ade80;
    --dv-borda: rgba(192, 132, 252, .55);
    --dv-brilho: 0 0 18px rgba(168, 85, 247, .45), 0 0 2px rgba(233, 213, 255, .9) inset;
    --dv-texto: #f3e8ff;
    --dv-texto2: #c4b5fd;
    --dv-raio: 18px;
}

/* ---------- fundo: nebulosa + estrelas ---------- */
html, body { color: var(--dv-texto) !important; }
body { position: relative; }

/* rachadura no tempo (Doctor Who) */

@keyframes dv-piscar { from { filter: brightness(.9); } to { filter: brightness(1.1); } }
@keyframes dv-raio {
    0%, 86%, 100% { opacity: .45; }
    88% { opacity: 1; filter: drop-shadow(0 0 14px #e879f9); }
    90% { opacity: .3; }
    92% { opacity: .95; }
}
.wrapper, .login-box, .register-box, .content-wrapper, .main-footer { position: relative; z-index: 1; }

/* ---------- estrutura ---------- */
.content-wrapper, .main-footer, .wrapper { background: transparent !important; }
.main-footer { border-top: 1px solid rgba(192, 132, 252, .2) !important; color: var(--dv-texto2) !important; }
.content-header h1, h1, h2, h3, h4, h5 { color: #fff !important; font-weight: 700; letter-spacing: .3px; }
.content-header h1 { border-left: 5px solid var(--dv-roxo); padding-left: 12px; text-shadow: 0 0 14px rgba(168, 85, 247, .6); }
a { color: var(--dv-lilas); }
a:hover { color: var(--dv-rosa); }
.text-muted { color: var(--dv-texto2) !important; }
.breadcrumb { background: transparent !important; }
.breadcrumb-item, .breadcrumb-item a, .breadcrumb-item.active { color: var(--dv-texto2) !important; }

/* barra de cima */
.main-header.navbar {
    background: rgba(10, 4, 20, .82) !important;
    border-bottom: 1px solid var(--dv-borda) !important;
    box-shadow: 0 4px 24px rgba(168, 85, 247, .25);
}
.main-header .nav-link, .main-header .text-gray-600 { color: var(--dv-lilas2) !important; }
.main-header .nav-item.dropdown:first-child .nav-link span,
#userDropdown .fa-coins { color: #fff !important; }
.main-header .navbar-nav.ml-auto > .nav-item:first-child > .nav-link {
    background: linear-gradient(135deg, var(--dv-roxo), var(--dv-rosa));
    border-radius: 999px; padding: 6px 16px !important; margin-top: 2px;
    box-shadow: 0 0 16px rgba(232, 121, 249, .55); font-weight: 700;
}

/* menu lateral */
.main-sidebar {
    background: linear-gradient(180deg, #120720 0%, #0a0414 100%) !important;
    border-right: 1px solid var(--dv-borda);
    box-shadow: 6px 0 30px rgba(168, 85, 247, .18) !important;
}
.brand-link { border-bottom: 1px solid rgba(192, 132, 252, .25) !important; }
.brand-link .brand-text { color: #fff !important; font-weight: 800 !important; letter-spacing: .5px; }
.brand-link .brand-image { box-shadow: 0 0 14px rgba(192, 132, 252, .8); }
.sidebar .user-panel { border-bottom: 1px solid rgba(192, 132, 252, .2) !important; }
.nav-sidebar .nav-header { color: var(--dv-lilas) !important; font-size: .72rem; letter-spacing: 1.5px; text-transform: uppercase; }
.nav-sidebar .nav-link {
    color: var(--dv-lilas2) !important; border-radius: 12px !important; margin: 3px 6px;
    border: 1px solid transparent; transition: all .2s;
}
.nav-sidebar .nav-link .nav-icon { color: var(--dv-lilas) !important; }
.nav-sidebar .nav-link:hover { background: rgba(168, 85, 247, .14) !important; border-color: rgba(192, 132, 252, .35); }
.nav-sidebar .nav-link.active, .nav-pills .nav-link.active {
    background: linear-gradient(90deg, rgba(168, 85, 247, .45), rgba(232, 121, 249, .18)) !important;
    border: 1px solid var(--dv-borda) !important; color: #fff !important;
    box-shadow: 0 0 16px rgba(168, 85, 247, .45), inset 4px 0 0 var(--dv-rosa) !important;
}
.nav-sidebar .nav-link.active .nav-icon { color: #fff !important; }
.nav-sidebar .badge { background: var(--dv-roxo) !important; box-shadow: 0 0 8px var(--dv-roxo); }

/* ---------- cards neon ---------- */
.card, .info-box, .small-box, .modal-content, .dropdown-menu, .list-group-item, .callout {
    background: var(--dv-card) !important; color: var(--dv-texto) !important;
    border: 1px solid var(--dv-borda) !important; border-radius: var(--dv-raio) !important;
    box-shadow: var(--dv-brilho) !important;
}
.card { overflow: hidden; }
.card-header, .card-footer, .modal-header, .modal-footer {
    background: rgba(168, 85, 247, .08) !important;
    border-color: rgba(192, 132, 252, .25) !important;
}
.card-title { color: #fff !important; font-weight: 700; }
.card-outline.card-primary { border-top: 3px solid var(--dv-roxo) !important; }

.info-box { padding: 16px !important; min-height: 110px; transition: transform .2s, box-shadow .2s; }
.info-box:hover { transform: translateY(-3px); box-shadow: 0 0 28px rgba(168, 85, 247, .6) !important; }
.info-box .info-box-icon {
    border-radius: 16px !important; width: 64px; font-size: 1.6rem;
    background: linear-gradient(135deg, var(--dv-roxo), #6d28d9) !important; color: #fff !important;
    box-shadow: 0 0 18px rgba(168, 85, 247, .7);
}
.info-box .info-box-text { color: var(--dv-texto2) !important; text-transform: uppercase; letter-spacing: 1px; font-size: .78rem; }
.info-box .info-box-number { color: #fff !important; font-size: 1.9rem; font-weight: 800; text-shadow: 0 0 12px rgba(192, 132, 252, .7); }
/* 2º card (moedas) em verde neon, igual carteira */
.row > div:nth-child(2) > .info-box { border-color: rgba(74, 222, 128, .6) !important; box-shadow: 0 0 18px rgba(74, 222, 128, .35) !important; }
.row > div:nth-child(2) > .info-box .info-box-icon { background: linear-gradient(135deg, #22c55e, #15803d) !important; box-shadow: 0 0 18px rgba(74, 222, 128, .7); }
/* 3º card em ciano */
.row > div:nth-child(3) > .info-box { border-color: rgba(103, 232, 249, .55) !important; box-shadow: 0 0 18px rgba(103, 232, 249, .3) !important; }
.row > div:nth-child(3) > .info-box .info-box-icon { background: linear-gradient(135deg, #06b6d4, #0e7490) !important; }

.small-box .inner h3, .small-box .inner p { color: #fff !important; }
.small-box .icon > i { color: rgba(233, 213, 255, .25) !important; }
.small-box-footer { background: rgba(168, 85, 247, .2) !important; color: #fff !important; }

/* ---------- botões ---------- */
.btn { border-radius: 12px !important; font-weight: 600; transition: all .2s; }
.btn-primary, .btn-info, .bg-primary {
    background: linear-gradient(135deg, var(--dv-roxo), #7c3aed) !important;
    border: 1px solid var(--dv-lilas) !important; color: #fff !important;
    box-shadow: 0 0 14px rgba(168, 85, 247, .5);
}
.btn-primary:hover, .btn-info:hover { background: linear-gradient(135deg, var(--dv-rosa), var(--dv-roxo)) !important; box-shadow: 0 0 22px rgba(232, 121, 249, .7); transform: translateY(-1px); }
.btn-success { background: linear-gradient(135deg, #22c55e, #16a34a) !important; border-color: #4ade80 !important; box-shadow: 0 0 12px rgba(74, 222, 128, .45); }
.btn-danger { background: linear-gradient(135deg, #f43f5e, #be123c) !important; border-color: #fb7185 !important; box-shadow: 0 0 12px rgba(244, 63, 94, .45); }
.btn-warning { background: linear-gradient(135deg, #f59e0b, #d97706) !important; border-color: #fbbf24 !important; color: #fff !important; }
.btn-secondary, .btn-default, .btn-outline-primary {
    background: rgba(168, 85, 247, .12) !important; border: 1px solid var(--dv-borda) !important; color: var(--dv-lilas2) !important;
}

/* ---------- formulários ---------- */
.form-control, .custom-select, .select2-selection, .input-group-text, .note-editor, textarea {
    background: rgba(10, 4, 20, .75) !important; color: #fff !important;
    border: 1px solid rgba(192, 132, 252, .4) !important; border-radius: 12px !important;
}
.input-group > .form-control { border-radius: 12px 0 0 12px !important; }
.input-group-append .input-group-text { border-radius: 0 12px 12px 0 !important; color: var(--dv-lilas) !important; }
.form-control:focus { border-color: var(--dv-rosa) !important; box-shadow: 0 0 0 3px rgba(232, 121, 249, .25) !important; }
.form-control::placeholder { color: rgba(196, 181, 253, .55) !important; }
label, .custom-control-label { color: var(--dv-lilas2) !important; }
.select2-dropdown, .select2-results__option { background: #12081f !important; color: #fff !important; }
.select2-results__option--highlighted { background: var(--dv-roxo) !important; }

/* ---------- tabelas ---------- */
.table, .dataTable { color: var(--dv-texto) !important; }
.table thead th { border-bottom: 1px solid var(--dv-borda) !important; color: var(--dv-lilas) !important; text-transform: uppercase; font-size: .78rem; letter-spacing: 1px; }
.table td, .table th { border-color: rgba(192, 132, 252, .15) !important; }
.table-striped tbody tr:nth-of-type(odd) { background: rgba(168, 85, 247, .06) !important; }
.table-hover tbody tr:hover { background: rgba(168, 85, 247, .14) !important; }
.page-item .page-link { background: transparent !important; color: var(--dv-lilas2) !important; border-color: rgba(192, 132, 252, .3) !important; }
.page-item.active .page-link { background: var(--dv-roxo) !important; border-color: var(--dv-lilas) !important; color: #fff !important; }

/* ---------- extras ---------- */
.dropdown-item { color: var(--dv-lilas2) !important; border-radius: 10px; }
.dropdown-item:hover { background: rgba(168, 85, 247, .2) !important; color: #fff !important; }
.dropdown-divider { border-color: rgba(192, 132, 252, .2) !important; }
.badge-primary, .badge-info { background: var(--dv-roxo) !important; }
.badge-success { background: #22c55e !important; }
.alert { border-radius: 14px !important; border: 1px solid var(--dv-borda) !important; background: var(--dv-card2) !important; color: #fff !important; }
.alert-danger { border-color: #fb7185 !important; }
.alert-success { border-color: #4ade80 !important; }
.progress { background: rgba(168, 85, 247, .15) !important; border-radius: 99px !important; }
.progress-bar { background: linear-gradient(90deg, var(--dv-roxo), var(--dv-rosa)) !important; }
hr { border-color: rgba(192, 132, 252, .2) !important; }
::-webkit-scrollbar { width: 8px; height: 8px; }
::-webkit-scrollbar-track { background: #0a0414; }
::-webkit-scrollbar-thumb { background: linear-gradient(var(--dv-roxo), var(--dv-rosa)); border-radius: 99px; }
::selection { background: var(--dv-roxo); color: #fff; }

/* ---------- login / cadastro ---------- */
.login-page, .register-page { background: transparent !important; }
.login-box .card, .register-box .card { padding: 6px; box-shadow: 0 0 40px rgba(168, 85, 247, .45) !important; }
.login-box .card-header img, .register-box .card-header img { max-width: 100%; filter: drop-shadow(0 0 12px rgba(168, 85, 247, .8)); }
.login-box-msg { color: var(--dv-lilas2) !important; }
.login-box .card-header a, .register-box .card-header a { color: #fff !important; text-shadow: 0 0 14px rgba(192, 132, 252, .8); }

/* celular: tudo um embaixo do outro, letra maior */
@media (max-width: 576px) {

    .info-box .info-box-number { font-size: 1.6rem; }
    .content-header h1 { font-size: 1.6rem; }
}

/* ---------- criar servidor: passos + cartões de categoria ---------- */
.dv-passos { display: grid; gap: 8px; margin-bottom: 18px; }
.dv-passo { display: flex; align-items: center; gap: 10px; color: var(--dv-lilas2); font-size: .95rem; }
.dv-passo span {
    flex: 0 0 30px; height: 30px; border-radius: 50%; display: grid; place-items: center; font-weight: 800; color: #fff;
    background: linear-gradient(135deg, var(--dv-roxo), var(--dv-rosa)); box-shadow: 0 0 12px rgba(232, 121, 249, .6);
}
.dv-cats { display: grid; grid-template-columns: repeat(auto-fit, minmax(210px, 1fr)); gap: 12px; }
.dv-cat {
    text-align: left; cursor: pointer; padding: 16px; border-radius: 16px; color: var(--dv-texto);
    background: rgba(10, 4, 20, .7); border: 1px solid rgba(192, 132, 252, .35);
    display: flex; flex-direction: column; gap: 6px; transition: all .2s;
}
.dv-cat .dv-ico {
    width: 52px; height: 52px; border-radius: 16px; display: grid; place-items: center; color: #fff;
    background: linear-gradient(135deg, rgba(168, 85, 247, .9), rgba(232, 121, 249, .5));
    border: 1px solid rgba(233, 213, 255, .5); box-shadow: 0 0 18px rgba(168, 85, 247, .55);
}
.dv-cat .dv-ico svg { width: 28px; height: 28px; filter: drop-shadow(0 0 4px rgba(255, 255, 255, .6)); }
.dv-cat b { font-size: 1.05rem; color: #fff; }
.dv-cat small { color: var(--dv-texto2); line-height: 1.35; }
.dv-cat:hover { border-color: var(--dv-lilas); transform: translateY(-2px); }
.dv-cat.ativo {
    border-color: var(--dv-rosa); background: linear-gradient(135deg, rgba(168, 85, 247, .35), rgba(232, 121, 249, .12));
    box-shadow: 0 0 22px rgba(232, 121, 249, .55);
}
.dv-cat.ativo .dv-ico { box-shadow: 0 0 26px rgba(232, 121, 249, .9); }
.dv-explica {
    margin-top: 10px; padding: 12px 14px; border-radius: 12px; color: var(--dv-lilas2);
    background: rgba(168, 85, 247, .1); border-left: 4px solid var(--dv-rosa);
}
[x-cloak] { display: none !important; }

/* criar servidor: cartões lado a lado (2x2 no celular, 4 no PC) */
.dv-cats { grid-template-columns: repeat(2, 1fr) !important; gap: 10px !important; }
@media (min-width: 992px) { .dv-cats { grid-template-columns: repeat(4, 1fr) !important; } }
.dv-cat { align-items: center; text-align: center; padding: 16px 10px !important; }
.dv-cat b { font-size: .95rem; }
.dv-cat small { font-size: .78rem; }

/* dashboard: ações rápidas em blocos */
.dv-rapido { display: grid; grid-template-columns: repeat(2, 1fr); gap: 12px; margin: 4px 0 18px; }
@media (min-width: 992px) { .dv-rapido { grid-template-columns: repeat(4, 1fr); } }
.dv-acao {
    display: flex; flex-direction: column; align-items: center; text-align: center; gap: 6px; padding: 18px 10px;
    border-radius: 18px; color: var(--dv-texto) !important; text-decoration: none !important;
    background: var(--dv-card); border: 1px solid var(--dv-borda); box-shadow: var(--dv-brilho); transition: all .2s;
}
.dv-acao:hover { transform: translateY(-3px); border-color: var(--dv-rosa); box-shadow: 0 0 26px rgba(232, 121, 249, .55); }
.dv-acao .dv-ico {
    width: 52px; height: 52px; border-radius: 16px; display: grid; place-items: center; color: #fff;
    background: linear-gradient(135deg, rgba(168, 85, 247, .9), rgba(232, 121, 249, .5));
    border: 1px solid rgba(233, 213, 255, .5); box-shadow: 0 0 18px rgba(168, 85, 247, .55);
}
.dv-acao .dv-ico svg { width: 28px; height: 28px; filter: drop-shadow(0 0 4px rgba(255, 255, 255, .6)); }
.dv-acao b { color: #fff; font-size: .95rem; }
.dv-acao small { color: var(--dv-texto2); font-size: .78rem; }

/* ===== MENU LATERAL PROFISSIONAL ===== */
.main-sidebar {
    background: linear-gradient(180deg, rgba(18, 7, 34, .92) 0%, rgba(8, 3, 16, .94) 100%) !important;
    border-right: 1px solid rgba(192, 132, 252, .35);
    box-shadow: 8px 0 40px rgba(0, 0, 0, .6), 2px 0 18px rgba(168, 85, 247, .25) !important;
}
.main-sidebar .brand-link {
    display: flex !important; align-items: center; gap: 12px; padding: 16px 16px !important; height: auto !important;
    background: linear-gradient(135deg, rgba(124, 58, 237, .28), rgba(192, 38, 211, .08)) !important;
    border-bottom: 1px solid rgba(192, 132, 252, .3) !important;
}
.main-sidebar .brand-link .brand-image {
    float: none !important; margin: 0 !important; width: 44px; height: 44px; max-height: none !important; opacity: 1 !important;
    border: 2px solid rgba(232, 121, 249, .8); box-shadow: 0 0 18px rgba(232, 121, 249, .7) !important;
}
.main-sidebar .brand-link .brand-text { font-size: 20px; font-weight: 900 !important; letter-spacing: .5px; line-height: 1.1; color: #fff !important; }
.main-sidebar .brand-link .brand-text::after {
    content: "HOSPEDAGEM DE BOTS 24H"; display: block; margin-top: 3px; font-size: 9px; font-weight: 800; letter-spacing: 2px;
    background: linear-gradient(90deg, #e879f9, #c084fc); -webkit-background-clip: text; background-clip: text; color: transparent;
}
.main-sidebar .sidebar { padding: 6px 10px 20px !important; }
.nav-sidebar .nav-header {
    display: flex; align-items: center; gap: 8px; padding: 18px 8px 6px !important;
    font-size: 10.5px !important; font-weight: 900; letter-spacing: 2.5px !important; color: #a78bdb !important;
}
.nav-sidebar .nav-header::after { content: ""; flex: 1; height: 1px; background: linear-gradient(90deg, rgba(192, 132, 252, .45), transparent); }
.nav-sidebar > .nav-item { margin: 2px 0; }
.nav-sidebar .nav-link {
    display: flex !important; align-items: center; gap: 12px; margin: 0 !important; padding: 9px 10px !important;
    border-radius: 14px !important; color: #e9d5ff !important; font-weight: 600; border: 1px solid transparent !important;
    transition: background .2s, border-color .2s, transform .2s;
}
.nav-sidebar .nav-link .nav-icon {
    flex: none; width: 36px !important; height: 36px; margin: 0 !important; display: grid !important; place-items: center;
    font-size: 15px !important; border-radius: 11px; color: #e9d5ff !important;
    background: rgba(168, 85, 247, .14); border: 1px solid rgba(192, 132, 252, .25);
    transition: background .2s, box-shadow .2s;
}
.nav-sidebar .nav-link p { flex: 1; margin: 0 !important; display: flex !important; align-items: center; justify-content: space-between; gap: 8px; }
.nav-sidebar .nav-link:not(.active):hover { background: rgba(168, 85, 247, .12) !important; border-color: rgba(192, 132, 252, .3) !important; transform: translateX(3px); }
.nav-sidebar .nav-link:not(.active):hover .nav-icon { background: rgba(168, 85, 247, .35); box-shadow: 0 0 12px rgba(168, 85, 247, .5); }
.nav-sidebar .nav-link.active, .nav-pills .nav-sidebar .nav-link.active {
    background: linear-gradient(90deg, rgba(124, 58, 237, .75), rgba(192, 38, 211, .35)) !important;
    border-color: rgba(232, 121, 249, .7) !important; color: #fff !important;
    box-shadow: 0 6px 22px rgba(168, 85, 247, .45), inset 3px 0 0 #f0abfc !important;
}
.nav-sidebar .nav-link.active .nav-icon { background: rgba(255, 255, 255, .18); border-color: rgba(255, 255, 255, .45); color: #fff !important; box-shadow: 0 0 14px rgba(255, 255, 255, .35); }
.nav-sidebar .nav-link .badge, .nav-sidebar .nav-link .right {
    position: static !important; margin: 0 !important; padding: 4px 8px !important; border-radius: 99px !important; font-size: 10.5px !important; font-weight: 900;
    background: linear-gradient(90deg, #a855f7, #e879f9) !important; color: #fff !important; box-shadow: 0 0 10px rgba(232, 121, 249, .55) !important;
}

/* ===== MENU LATERAL: ícones de linha (sem emoji) ===== */
.nav-sidebar a.nav-link[href$="/home"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/servers"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/store"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/ticket"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/profile"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/notifications"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/preferences"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/overview"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/ticket"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/ticket/blacklist"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/roles"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/settings#icons"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/settings"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/api"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/users"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/servers"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/products"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/store"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/vouchers"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/coupons"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/partners"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/payments"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/usefullinks"] .nav-icon::before, .nav-sidebar a.nav-link[href$="/admin/activitylogs"] .nav-icon::before {
    content: "" !important; display: block; width: 19px; height: 19px; background: currentColor;
}
.nav-sidebar a.nav-link[href$="/home"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 10.5 12 3l9 7.5%22/%3E%3Cpath d=%22M5 9.5V21h14V9.5%22/%3E%3Cpath d=%22M10 21v-6h4v6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 10.5 12 3l9 7.5%22/%3E%3Cpath d=%22M5 9.5V21h14V9.5%22/%3E%3Cpath d=%22M10 21v-6h4v6%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/servers"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%223%22 y=%223%22 width=%2218%22 height=%227%22 rx=%222%22/%3E%3Crect x=%223%22 y=%2214%22 width=%2218%22 height=%227%22 rx=%222%22/%3E%3Cpath d=%22M7 6.5h.01M7 17.5h.01M11 6.5h6M11 17.5h6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%223%22 y=%223%22 width=%2218%22 height=%227%22 rx=%222%22/%3E%3Crect x=%223%22 y=%2214%22 width=%2218%22 height=%227%22 rx=%222%22/%3E%3Cpath d=%22M7 6.5h.01M7 17.5h.01M11 6.5h6M11 17.5h6%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/store"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%229%22 cy=%229%22 r=%226%22/%3E%3Cpath d=%22M18.1 10.4A6 6 0 1 1 10.4 18.1%22/%3E%3Cpath d=%22M9 6.5v5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%229%22 cy=%229%22 r=%226%22/%3E%3Cpath d=%22M18.1 10.4A6 6 0 1 1 10.4 18.1%22/%3E%3Cpath d=%22M9 6.5v5%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/ticket"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z%22/%3E%3Cpath d=%22M8 9h8M8 13h5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z%22/%3E%3Cpath d=%22M8 9h8M8 13h5%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/profile"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%228%22 r=%224%22/%3E%3Cpath d=%22M4 21a8 8 0 0 1 16 0%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%228%22 r=%224%22/%3E%3Cpath d=%22M4 21a8 8 0 0 1 16 0%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/notifications"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9%22/%3E%3Cpath d=%22M13.7 21a2 2 0 0 1-3.4 0%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9%22/%3E%3Cpath d=%22M13.7 21a2 2 0 0 1-3.4 0%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/preferences"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M4 21v-7M4 10V3M12 21v-9M12 8V3M20 21v-5M20 12V3M1 14h6M9 8h6M17 16h6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M4 21v-7M4 10V3M12 21v-9M12 8V3M20 21v-5M20 12V3M1 14h6M9 8h6M17 16h6%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/overview"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 20h18%22/%3E%3Crect x=%225%22 y=%2211%22 width=%223%22 height=%226%22 rx=%221%22/%3E%3Crect x=%2210.5%22 y=%225%22 width=%223%22 height=%2212%22 rx=%221%22/%3E%3Crect x=%2216%22 y=%2213%22 width=%223%22 height=%224%22 rx=%221%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 20h18%22/%3E%3Crect x=%225%22 y=%2211%22 width=%223%22 height=%226%22 rx=%221%22/%3E%3Crect x=%2210.5%22 y=%225%22 width=%223%22 height=%2212%22 rx=%221%22/%3E%3Crect x=%2216%22 y=%2213%22 width=%223%22 height=%224%22 rx=%221%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/ticket"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 7h18v3a2 2 0 0 0 0 4v3H3v-3a2 2 0 0 0 0-4z%22/%3E%3Cpath d=%22M14 7v2M14 11v2M14 15v2%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M3 7h18v3a2 2 0 0 0 0 4v3H3v-3a2 2 0 0 0 0-4z%22/%3E%3Cpath d=%22M14 7v2M14 11v2M14 15v2%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/ticket/blacklist"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%229%22/%3E%3Cpath d=%22M5.6 5.6l12.8 12.8%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%229%22/%3E%3Cpath d=%22M5.6 5.6l12.8 12.8%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/roles"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z%22/%3E%3Cpath d=%22M9 12l2 2 4-4%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z%22/%3E%3Cpath d=%22M9 12l2 2 4-4%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/settings#icons"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%223%22/%3E%3Cpath d=%22M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%223%22/%3E%3Cpath d=%22M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/settings"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%223%22/%3E%3Cpath d=%22M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%223%22/%3E%3Cpath d=%22M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06A1.65 1.65 0 0 0 4.68 15a1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06A1.65 1.65 0 0 0 9 4.68a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06A1.65 1.65 0 0 0 19.4 9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/api"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%227.5%22 cy=%2215.5%22 r=%224.5%22/%3E%3Cpath d=%22M10.7 12.3 21 2M16 7l3 3M19 4l2 2%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%227.5%22 cy=%2215.5%22 r=%224.5%22/%3E%3Cpath d=%22M10.7 12.3 21 2M16 7l3 3M19 4l2 2%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/users"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2%22/%3E%3Ccircle cx=%229%22 cy=%227%22 r=%224%22/%3E%3Cpath d=%22M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2%22/%3E%3Ccircle cx=%229%22 cy=%227%22 r=%224%22/%3E%3Cpath d=%22M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/servers"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cellipse cx=%2212%22 cy=%225%22 rx=%229%22 ry=%223%22/%3E%3Cpath d=%22M21 12c0 1.66-4 3-9 3s-9-1.34-9-3%22/%3E%3Cpath d=%22M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cellipse cx=%2212%22 cy=%225%22 rx=%229%22 ry=%223%22/%3E%3Cpath d=%22M21 12c0 1.66-4 3-9 3s-9-1.34-9-3%22/%3E%3Cpath d=%22M3 5v14c0 1.66 4 3 9 3s9-1.34 9-3V5%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/products"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M21 8 12 3 3 8v8l9 5 9-5z%22/%3E%3Cpath d=%22M3 8l9 5 9-5M12 13v8%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M21 8 12 3 3 8v8l9 5 9-5z%22/%3E%3Cpath d=%22M3 8l9 5 9-5M12 13v8%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/store"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%229%22 cy=%2221%22 r=%221%22/%3E%3Ccircle cx=%2220%22 cy=%2221%22 r=%221%22/%3E%3Cpath d=%22M1 1h4l2.7 13.4a2 2 0 0 0 2 1.6h9.7a2 2 0 0 0 2-1.6L23 6H6%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%229%22 cy=%2221%22 r=%221%22/%3E%3Ccircle cx=%2220%22 cy=%2221%22 r=%221%22/%3E%3Cpath d=%22M1 1h4l2.7 13.4a2 2 0 0 0 2 1.6h9.7a2 2 0 0 0 2-1.6L23 6H6%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/vouchers"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M20.6 13.4 13.4 20.6a2 2 0 0 1-2.8 0L3 13V3h10l7.6 7.6a2 2 0 0 1 0 2.8z%22/%3E%3Ccircle cx=%227.5%22 cy=%227.5%22 r=%221.5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M20.6 13.4 13.4 20.6a2 2 0 0 1-2.8 0L3 13V3h10l7.6 7.6a2 2 0 0 1 0 2.8z%22/%3E%3Ccircle cx=%227.5%22 cy=%227.5%22 r=%221.5%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/coupons"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M19 5 5 19%22/%3E%3Ccircle cx=%226.5%22 cy=%226.5%22 r=%222.5%22/%3E%3Ccircle cx=%2217.5%22 cy=%2217.5%22 r=%222.5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M19 5 5 19%22/%3E%3Ccircle cx=%226.5%22 cy=%226.5%22 r=%222.5%22/%3E%3Ccircle cx=%2217.5%22 cy=%2217.5%22 r=%222.5%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/partners"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%229%22/%3E%3Cpath d=%22M8 12l3 3 5-5%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Ccircle cx=%2212%22 cy=%2212%22 r=%229%22/%3E%3Cpath d=%22M8 12l3 3 5-5%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/payments"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%222%22 y=%225%22 width=%2220%22 height=%2214%22 rx=%222%22/%3E%3Cpath d=%22M2 10h20M6 15h4%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Crect x=%222%22 y=%225%22 width=%2220%22 height=%2214%22 rx=%222%22/%3E%3Cpath d=%22M2 10h20M6 15h4%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/usefullinks"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M10 13a5 5 0 0 0 7.5.5l3-3a5 5 0 0 0-7-7l-1.7 1.7%22/%3E%3Cpath d=%22M14 11a5 5 0 0 0-7.5-.5l-3 3a5 5 0 0 0 7 7l1.7-1.7%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M10 13a5 5 0 0 0 7.5.5l3-3a5 5 0 0 0-7-7l-1.7 1.7%22/%3E%3Cpath d=%22M14 11a5 5 0 0 0-7.5-.5l-3 3a5 5 0 0 0 7 7l1.7-1.7%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar a.nav-link[href$="/admin/activitylogs"] .nav-icon::before { -webkit-mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z%22/%3E%3Cpath d=%22M14 2v6h6M8 13h8M8 17h8%22/%3E%3C/svg%3E") center / contain no-repeat; mask: url("data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 viewBox=%220 0 24 24%22 fill=%22none%22 stroke=%22%23000%22 stroke-width=%222%22 stroke-linecap=%22round%22 stroke-linejoin=%22round%22%3E%3Cpath d=%22M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z%22/%3E%3Cpath d=%22M14 2v6h6M8 13h8M8 17h8%22/%3E%3C/svg%3E") center / contain no-repeat; }
.nav-sidebar .nav-link .nav-icon { color: #d8b4fe !important; }
.nav-sidebar .nav-link.active .nav-icon, .nav-sidebar .nav-link:hover .nav-icon { color: #fff !important; }

/* ===== RODAPÉ ORGANIZADO ===== */
html body .main-footer {
    display: flex !important; flex-direction: column; align-items: center; justify-content: center; gap: 6px;
    text-align: center; padding: 18px 14px 22px !important; font-size: 13px; line-height: 1.5;
    background: rgba(6, 2, 13, .88) !important; border-top: 1px solid rgba(192, 132, 252, .3) !important; color: #c4b5fd !important;
}
.main-footer > div { display: block !important; }
.dvcl-rodape { display: flex; flex-direction: column; align-items: center; gap: 2px; }
.dvcl-rodape .m { font-size: 15px; font-weight: 900; color: #fff; letter-spacing: .5px; }
.dvcl-rodape .m span { color: #e879f9; }
.dvcl-rodape small { font-size: 11.5px; color: #a993cf; }
.main-footer a { color: #e9d5ff !important; }

/* ===== DVCLhost — FUNDO ANIMADO (imagem + raios + faíscas + névoa) ===== */
html { background: #05010b !important; touch-action: pan-x pan-y; -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
html body, html body.dark-mode { background: transparent !important; background-color: transparent !important; }
html body.dark-mode .content-wrapper, html body.dark-mode .main-footer, html body .wrapper { background: transparent !important; background-color: transparent !important; }
/* 1) imagem com zoom lento "respirando" */
html::before {
    content: ""; position: fixed; inset: -4%; z-index: -4; pointer-events: none;
    background: url("/img/dvcl-fundo.jpg") center 30% / cover no-repeat;
    animation: dvFundoZoom 45s ease-in-out infinite alternate;
    will-change: transform;
}
/* 2) escurecido pra ler (fixo, sem piscar) */
html::after {
    content: ""; position: fixed; inset: 0; z-index: -3; pointer-events: none;
    background:
        radial-gradient(ellipse 90% 55% at 50% 15%, rgba(168, 85, 247, .18), transparent 70%),
        linear-gradient(180deg, rgba(5, 1, 11, .5) 0%, rgba(5, 1, 11, .7) 45%, rgba(5, 1, 11, .85) 100%);
}
/* 3) faíscas roxas subindo */
body::before {
    content: ""; position: fixed; left: 0; right: 0; top: 0; height: 200vh; z-index: -2; pointer-events: none;
    background-image:
        radial-gradient(3px 3px at 20px 30px, #f0abfc, transparent 60%),
        radial-gradient(1.5px 1.5px at 90px 140px, #e9d5ff, transparent 60%),
        radial-gradient(3.5px 3.5px at 160px 80px, #e879f9, transparent 60%),
        radial-gradient(1.5px 1.5px at 230px 210px, #fff, transparent 60%),
        radial-gradient(2px 2px at 300px 40px, #f5d0fe, transparent 60%),
        radial-gradient(1px 1px at 60px 260px, #fff, transparent 60%),
        radial-gradient(2px 2px at 260px 300px, #a855f7, transparent 60%);
    background-size: 300px 300px;
    opacity: .95;
    animation: dvFundoFaisca 26s linear infinite;
    will-change: transform;
}
/* 4) névoa roxa andando embaixo */
body::after {
    content: ""; position: fixed; left: -50%; right: auto; top: auto; bottom: -6vh; width: 200%; height: 42vh; z-index: -1;
    pointer-events: none; opacity: .55;
    background:
        radial-gradient(ellipse 22% 60% at 15% 70%, rgba(168, 85, 247, .55), transparent 70%),
        radial-gradient(ellipse 25% 55% at 45% 80%, rgba(232, 121, 249, .35), transparent 70%),
        radial-gradient(ellipse 22% 60% at 70% 75%, rgba(124, 58, 237, .5), transparent 70%),
        radial-gradient(ellipse 20% 50% at 92% 70%, rgba(192, 132, 252, .4), transparent 70%);
    animation: dvFundoNevoa 34s ease-in-out infinite alternate;
    will-change: transform;
}
@keyframes dvFundoZoom { from { transform: scale(1); } to { transform: scale(1.04); } }
@keyframes dvFundoFaisca { from { transform: translateY(0); } to { transform: translateY(-100vh); } }
@keyframes dvFundoNevoa { from { transform: translateX(0); } to { transform: translateX(25%); } }
@media (prefers-reduced-motion: reduce) {
    html::before, html::after, body::before, body::after { animation: none !important; }
}

/* 5) EFEITOS POR CIMA DE TUDO: estrelas piscando + estrelas cadentes (não atrapalham o toque) */
body > .wrapper::before, body > .login-box::before, body > .register-box::before {
    content: ""; position: fixed; inset: 0; z-index: 2147483000; pointer-events: none;
    background-image:
        radial-gradient(1.6px 1.6px at 12% 22%, #fff, transparent 70%),
        radial-gradient(1.2px 1.2px at 78% 12%, #f5d0fe, transparent 70%),
        radial-gradient(2px 2px at 64% 58%, #fff, transparent 70%),
        radial-gradient(1.3px 1.3px at 30% 80%, #e9d5ff, transparent 70%),
        radial-gradient(1.8px 1.8px at 90% 72%, #fff, transparent 70%),
        radial-gradient(1.2px 1.2px at 46% 38%, #f0abfc, transparent 70%),
        radial-gradient(1.5px 1.5px at 6% 62%, #fff, transparent 70%),
        radial-gradient(1.4px 1.4px at 55% 92%, #e9d5ff, transparent 70%);
    background-size: 420px 520px;
    animation: dvPisca 2.8s ease-in-out infinite alternate;
}
body > .wrapper::after, body > .login-box::after, body > .register-box::after {
    content: ""; position: fixed; z-index: 2147483001; pointer-events: none;
    top: -30vh; left: -60vw; width: 220vw; height: 160vh;
    background-image:
        linear-gradient(90deg, transparent, rgba(255, 255, 255, .95) 92%, #fff),
        linear-gradient(90deg, transparent, rgba(240, 171, 252, .9) 92%, #fff),
        linear-gradient(90deg, transparent, rgba(233, 213, 255, .85) 92%, #fff);
    background-size: 170px 3px, 120px 3px, 140px 2px;
    background-position: 30% 18%, 48% 52%, 12% 80%;
    background-repeat: no-repeat;
    transform: rotate(28deg) translateX(-40%);
    animation: dvCadente 7s linear infinite;
    will-change: transform, opacity;
}
@keyframes dvPisca { from { opacity: .25; } to { opacity: .85; } }
@keyframes dvCadente {
    0% { transform: rotate(28deg) translateX(-40%); opacity: 0; }
    3% { opacity: 1; }
    22% { transform: rotate(28deg) translateX(30%); opacity: 1; }
    26%, 100% { transform: rotate(28deg) translateX(30%); opacity: 0; }
}
@media (prefers-reduced-motion: reduce) { body > .wrapper::before, body > .login-box::before, body > .register-box::before, body > .wrapper::after, body > .login-box::after, body > .register-box::after { animation: none !important; } body > .wrapper::after, body > .login-box::after, body > .register-box::after { display: none; } }

/* ===== AVISOS (janelas e notificações) no tema da DVCLhost ===== */
.swal2-container.swal2-backdrop-show:has(> .swal2-popup:not(.swal2-toast)) { background: rgba(3, 1, 8, .72) !important; }
.swal2-container:has(> .swal2-toast) { background: transparent !important; }
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) {
    width: min(400px, 92vw) !important; padding: 24px 18px 20px !important; border-radius: 22px !important; color: #e9d5ff !important;
    background: linear-gradient(180deg, #1c0b33, #0a0414) !important; border: 1px solid rgba(232, 121, 249, .5) !important;
    box-shadow: 0 24px 60px rgba(0, 0, 0, .6), 0 0 40px rgba(168, 85, 247, .3) !important;
}
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-title { color: #fff !important; font-size: 21px !important; font-weight: 900 !important; padding: 4px 0 0 !important; }
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-html-container { color: #d8c7f5 !important; font-size: 14.5px !important; line-height: 1.5 !important; margin: 10px 6px 0 !important; }
.swal2-popup:not(.swal2-toast) .swal2-icon { width: 64px !important; height: 64px !important; margin: 4px auto 6px !important; border-width: 2px !important; }
.swal2-popup:not(.swal2-toast) .swal2-icon .swal2-icon-content { font-size: 38px !important; }
.swal2-popup:not(.swal2-toast) .swal2-icon.swal2-error { border-color: rgba(248, 113, 113, .7) !important; background: rgba(239, 68, 68, .1); box-shadow: 0 0 22px rgba(239, 68, 68, .35); }
.swal2-popup:not(.swal2-toast) .swal2-icon.swal2-error [class^=swal2-x-mark-line] { background: #f87171 !important; height: 4px !important; width: 30px !important; top: 29px !important; }
.swal2-popup:not(.swal2-toast) .swal2-icon.swal2-error .swal2-x-mark-line-left { left: 15px !important; }
.swal2-popup:not(.swal2-toast) .swal2-icon.swal2-error .swal2-x-mark-line-right { right: 15px !important; }
.swal2-popup:not(.swal2-toast) .swal2-icon.swal2-warning { border-color: rgba(250, 204, 21, .7) !important; color: #facc15 !important; background: rgba(250, 204, 21, .08); }
.swal2-popup:not(.swal2-toast) .swal2-icon.swal2-info, .swal2-popup:not(.swal2-toast) .swal2-icon.swal2-question { border-color: rgba(192, 132, 252, .7) !important; color: #e879f9 !important; background: rgba(168, 85, 247, .1); }
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-actions { width: 100%; gap: 9px; margin-top: 20px !important; flex-wrap: nowrap; }
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-actions button { flex: 1; margin: 0 !important; height: 46px; border-radius: 13px !important; font-size: 15px !important; font-weight: 900 !important; box-shadow: none !important; }
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-confirm { background: linear-gradient(135deg, #7c3aed, #c026d3) !important; border: 0 !important; color: #fff !important; box-shadow: 0 6px 18px rgba(168, 85, 247, .4) !important; }
.swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-cancel, .swal2-popup:not(.swal2-toast):not(.dvsv-pop) .swal2-deny { background: rgba(168, 85, 247, .1) !important; border: 1px solid rgba(192, 132, 252, .45) !important; color: #e9d5ff !important; }
.swal2-popup.swal2-icon-error:not(.swal2-toast) .swal2-confirm, .swal2-popup.swal2-icon-error:not(.swal2-toast) .swal2-confirm:focus { background: rgba(168, 85, 247, .18) !important; border: 1px solid rgba(232, 121, 249, .5) !important; box-shadow: none !important; }
/* notificações pequenas (salvo, atualizado...) */
.swal2-popup.swal2-toast { background: rgba(20, 8, 38, .96) !important; color: #f3e8ff !important; border-radius: 15px !important; padding: 10px 14px !important;
    border: 1px solid rgba(192, 132, 252, .35) !important; border-left: 4px solid #a855f7 !important; box-shadow: 0 12px 30px rgba(0, 0, 0, .5), 0 0 20px rgba(168, 85, 247, .25) !important; }
.swal2-popup.swal2-toast.swal2-icon-success { border-left-color: #4ade80 !important; }
.swal2-popup.swal2-toast.swal2-icon-error { border-left-color: #f87171 !important; }
.swal2-popup.swal2-toast.swal2-icon-warning { border-left-color: #facc15 !important; }
.swal2-popup.swal2-toast .swal2-title { color: #fff !important; font-size: 14px !important; font-weight: 800 !important; }
.swal2-popup.swal2-toast .swal2-timer-progress-bar { background: linear-gradient(90deg, #a855f7, #e879f9) !important; }

/* ===== TABELAS: no celular cada linha vira uma caixinha ===== */
.dataTables_wrapper .dataTables_filter input { min-width: 200px; height: 40px; padding: 0 12px; border-radius: 12px !important; }
@media (max-width: 991px) {
    .dataTables_wrapper .dataTables_length, .dataTables_wrapper .dataTables_filter { text-align: left !important; }
    .dataTables_wrapper .dataTables_filter label, .dataTables_wrapper .dataTables_filter input { width: 100% !important; margin: 0 !important; }
    .dataTables_wrapper .dataTables_length { display: none; }
    .card-body:has(> .dataTables_wrapper), .card-body:has(table.dvtb) { overflow: visible !important; }
    .table-responsive:has(table.dvtb) { overflow: visible !important; }
    table.dvtb { display: block; width: 100% !important; border: 0 !important; background: transparent !important; margin-top: 10px !important; }
    table.dvtb thead { display: none !important; }
    table.dvtb tbody { display: grid; gap: 10px; width: 100%; }
    table.dvtb tbody tr { position: relative; display: grid !important; grid-template-columns: 1fr 1fr; gap: 6px; padding: 12px 12px 12px 16px; border-radius: 16px;
        background: rgba(18, 8, 34, .84) !important; border: 1px solid rgba(192, 132, 252, .24) !important; box-shadow: 0 6px 18px rgba(0, 0, 0, .3); overflow: hidden; }
    table.dvtb tbody tr::before { content: ""; position: absolute; left: 0; top: 0; bottom: 0; width: 4px; background: linear-gradient(180deg, #a855f7, #e879f9); }
    table.dvtb tbody td { display: block; min-width: 0; padding: 7px 9px !important; border: 0 !important; border-radius: 11px; font-size: .82rem; line-height: 1.35;
        color: #fff; background: rgba(0, 0, 0, .3); word-break: break-word; text-align: left !important; }
    table.dvtb tbody td::before { content: attr(data-label); display: block; margin-bottom: 2px; font-size: .6rem; font-weight: 800; letter-spacing: .5px; text-transform: uppercase; color: #8e7bb5; }
    table.dvtb tbody td[data-label=""]::before { display: none; }
    table.dvtb tbody td.dvtb-tit:not(.dvtb-acoes):not([data-label=""]) { grid-column: 1 / -1; background: none; padding: 2px 34px 4px 2px !important; font-size: 1rem; font-weight: 800; }
    table.dvtb tbody td.dvtb-tit:not(.dvtb-acoes)::before { display: none; }
    table.dvtb tbody td[data-label=""]:not(.dvtb-acoes):not([colspan]) { position: absolute; top: 12px; right: 12px; padding: 0 !important; background: none; font-size: .9rem; }
    table.dvtb tbody td.dvtb-vazio { display: none; }
    table.dvtb tbody td.dvtb-acoes { grid-column: 1 / -1; background: none; padding: 4px 0 0 !important; }
    table.dvtb tbody td.dvtb-acoes::before { display: none; }
    table.dvtb tbody td.dvtb-acoes > *, table.dvtb tbody td.dvtb-acoes form { display: inline-flex; margin: 0 4px 4px 0 !important; }
    table.dvtb tbody td.dvtb-acoes .btn { min-width: 40px; height: 36px; border-radius: 11px !important; display: inline-flex; align-items: center; justify-content: center; gap: 5px; }
    table.dvtb tbody td[colspan] { grid-column: 1 / -1; text-align: center !important; background: none; color: #b9a6dd; }
    table.dvtb tbody tr:has(td[colspan])::before { display: none; }
    .dataTables_wrapper .dataTables_info { text-align: center; font-size: .8rem; color: #b9a6dd; padding-top: 12px !important; }
    .dataTables_wrapper .dataTables_paginate { display: flex; justify-content: center; }
}
@media (max-width: 991px) {
    table.dvtb tbody td.dataTables_empty { padding: 26px 14px !important; border: 1px dashed rgba(192, 132, 252, .35) !important; border-radius: 16px; background: rgba(18, 8, 34, .6) !important; color: #cdbdf0; font-weight: 700; }
    table.dvtb tbody td.dataTables_empty::after { content: "Quando tiver algo, aparece aqui em caixinhas."; display: block; margin-top: 4px; font-size: .72rem; font-weight: 500; color: #8e7bb5; }
    table.dvtb tbody tr:has(td.dataTables_empty) { background: none !important; border: 0 !important; box-shadow: none !important; padding: 0; }
}
@media (max-width: 991px) {
    table.dvtb tbody td.dvtb-tit { order: -1; }
    /* tabelas de 2 colunas (ex.: Recursos / Quantidade): uma linha por item */
    table.dvtb.dvtb-2 tbody { gap: 7px; }
    table.dvtb.dvtb-2 tbody tr { grid-template-columns: 1fr auto; align-items: center; padding: 10px 14px 10px 16px; border-radius: 14px; }
    table.dvtb.dvtb-2 tbody td { background: none; padding: 0 !important; font-size: .9rem; }
    table.dvtb.dvtb-2 tbody td::before { display: none; }
    table.dvtb.dvtb-2 tbody td:last-child:not(:first-child) { font-weight: 800; color: #e9d5ff; text-align: right !important; }
    /* Configurações */
    .dv-config .nav-sidebar { flex-direction: row !important; flex-wrap: nowrap; overflow-x: auto; gap: 8px; padding: 2px 2px 10px; scrollbar-width: none; }
    .dv-config .nav-sidebar::-webkit-scrollbar { display: none; }
    .dv-config .nav-sidebar .nav-item { flex: 0 0 auto; }
    .dv-config .nav-sidebar .nav-link { display: flex; align-items: center; gap: 7px; white-space: nowrap; padding: 8px 13px !important; border-radius: 999px !important;
        background: rgba(18, 8, 34, .8); border: 1px solid rgba(192, 132, 252, .28); color: #e9d5ff !important; }
    .dv-config .nav-sidebar .nav-link.active { background: linear-gradient(135deg, #9333ea, #c026d3) !important; border-color: transparent; color: #fff !important; }
    .dv-config .nav-sidebar .nav-link, .dv-config .nav-sidebar .nav-item { border-left: 0 !important; box-shadow: none !important; }
    .dv-config .nav-sidebar .nav-link::before, .dv-config .nav-sidebar .nav-link::after { display: none !important; }
    .dv-config .nav-sidebar .nav-link p { margin: 0; display: inline; }
    .dv-config .nav-sidebar .nav-link .nav-icon { margin: 0 !important; width: auto !important; font-size: .85rem; }
    .dv-config [data-target="#collapseExtensions"] { width: 100%; border-radius: 12px; margin-bottom: 10px !important; }
    .dv-config .tab-pane { padding: 0 !important; }
    .dv-config .tab-pane form > .row.mb-3 { margin: 0 0 10px !important; padding: 12px 12px 12px 16px; position: relative; overflow: hidden; border-radius: 16px;
        background: rgba(18, 8, 34, .84); border: 1px solid rgba(192, 132, 252, .24); box-shadow: 0 6px 18px rgba(0, 0, 0, .3); }
    .dv-config .tab-pane form > .row.mb-3::before { content: ""; position: absolute; left: 0; top: 0; bottom: 0; width: 4px; background: linear-gradient(180deg, #a855f7, #e879f9); }
    .dv-config .tab-pane form > .row.mb-3 > [class*="col-"] { padding: 0 !important; }
    .dv-config .tab-pane form > .row.mb-3 label { margin-bottom: 7px; font-size: .78rem; font-weight: 800; letter-spacing: .3px; text-transform: uppercase; color: #c4b5fd; }
    .dv-config .tab-pane form .form-control, .dv-config .tab-pane form .custom-select { height: 42px; border-radius: 12px !important; }
    .dv-config .tab-pane form input[type="checkbox"] { width: 22px; height: 22px; accent-color: #a855f7; }
    .dv-config .tab-pane form .btn-primary { width: 100%; height: 46px; border-radius: 14px !important; font-weight: 800; }
    .dv-config .tab-pane form .col-12.d-flex.justify-content-end { padding: 0 !important; }
}

/* saldo no topo: moeda DVCL + valor + nome + botão de comprar */
.main-header .navbar-nav.ml-auto > .nav-item:first-child > .nav-link:has(.dvsal) { padding: 4px 5px 4px 5px !important; background: linear-gradient(135deg, rgba(124, 58, 237, .85), rgba(192, 38, 211, .75)) !important;
    border: 1px solid rgba(232, 121, 249, .6); box-shadow: 0 0 14px rgba(192, 38, 211, .45) !important; }
.dvsal { display: inline-flex !important; align-items: center; gap: 7px; margin: 0 !important; }
.dvsal-ic { width: 30px; height: 30px; border-radius: 50%; display: grid; place-items: center; color: #78350f;
    background: radial-gradient(circle at 35% 30%, #fef9c3, #facc15 45%, #b45309 90%); box-shadow: 0 0 8px rgba(250, 204, 21, .6), inset 0 -2px 4px rgba(120, 53, 15, .45); }
.dvsal-ic svg { width: 16px; height: 16px; }
.dvsal-v { display: flex; flex-direction: column; line-height: 1; }
.dvsal-v b { font-size: 15px; font-weight: 900; color: #fff; letter-spacing: .2px; }
.dvsal-v small { margin-top: 2px; font-size: 8.5px; font-weight: 900; letter-spacing: .8px; text-transform: uppercase; color: #fde68a; }
.dvsal-mais { width: 26px; height: 26px; border-radius: 50%; display: grid; place-items: center; color: #fff; background: rgba(0, 0, 0, .35); border: 1px solid rgba(255, 255, 255, .35); }
.dvsal-mais svg { width: 13px; height: 13px; }
FIMDVCL
mkdir -p "$(dirname "$L/public/dvcl-site.css")"
cat > "$L/public/dvcl-site.css" <<'FIMDVCL'
/* DVCLhost — site (página inicial e central de ajuda). Só CSS, sem nada externo. */
:root {
    --fundo: #07030f; --card: rgba(24, 11, 44, .78); --borda: rgba(192, 132, 252, .38);
    --roxo: #a855f7; --lilas: #c084fc; --lilas2: #e9d5ff; --rosa: #e879f9; --verde: #4ade80;
    --texto: #f3e8ff; --texto2: #c4b5fd;
}
* { box-sizing: border-box; margin: 0; padding: 0; }
html { scroll-behavior: smooth; }
body {
    font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; color: var(--texto);
    background: var(--fundo); line-height: 1.55; overflow-x: hidden; min-height: 100vh;
}


@keyframes raio { 0%, 86%, 100% { opacity: .4 } 88% { opacity: 1 } 90% { opacity: .25 } 92% { opacity: .9 } }
a { color: var(--lilas); text-decoration: none; }
.wrap { width: min(1100px, 92%); margin: 0 auto; }

/* topo */
.topo { position: sticky; top: 0; z-index: 10; background: rgba(7, 3, 15, .78); border-bottom: 1px solid var(--borda); }
.topo .wrap { display: flex; align-items: center; justify-content: space-between; gap: 10px; padding: 12px 0; }
.marca { display: flex; align-items: center; gap: 10px; font-weight: 800; font-size: 1.2rem; color: #fff; }
.marca img { width: 38px; height: 38px; border-radius: 50%; box-shadow: 0 0 14px rgba(192, 132, 252, .8); }
.marca span { color: var(--lilas); }
.menu { display: flex; gap: 8px; }

/* botões */
.btn {
    display: inline-flex; align-items: center; justify-content: center; gap: 8px; padding: 12px 20px;
    border-radius: 14px; font-weight: 700; color: #fff; border: 1px solid var(--lilas); cursor: pointer;
    background: linear-gradient(135deg, var(--roxo), #7c3aed); box-shadow: 0 0 18px rgba(168, 85, 247, .5);
    transition: transform .2s, box-shadow .2s; font-size: 1rem;
}
.btn:hover { transform: translateY(-2px); box-shadow: 0 0 26px rgba(232, 121, 249, .7); }
.btn.sec { background: rgba(168, 85, 247, .12); box-shadow: none; }
.btn.verde { background: linear-gradient(135deg, #22c55e, #15803d); border-color: #4ade80; box-shadow: 0 0 18px rgba(74, 222, 128, .45); }
.btn.peq { padding: 9px 14px; font-size: .9rem; }

/* hero */
.hero { padding: 70px 0 50px; text-align: center; }
.hero img.logo { width: min(520px, 90%); filter: drop-shadow(0 0 22px rgba(168, 85, 247, .7)); }
.selo { display: inline-block; margin: 22px 0 10px; padding: 6px 14px; border-radius: 99px; font-size: .85rem; color: var(--lilas2); border: 1px solid var(--borda); background: rgba(168, 85, 247, .12); }
.hero h1 { font-size: clamp(1.9rem, 6vw, 3.2rem); line-height: 1.15; margin: 8px 0 14px; }
.hero h1 b { background: linear-gradient(90deg, var(--lilas), var(--rosa)); -webkit-background-clip: text; background-clip: text; color: transparent; }
.hero p { color: var(--texto2); font-size: 1.1rem; max-width: 640px; margin: 0 auto 26px; }
.acoes { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }

/* seções */
section { padding: 50px 0; }
h2 { font-size: clamp(1.5rem, 4.5vw, 2.2rem); text-align: center; margin-bottom: 8px; }
.sub { text-align: center; color: var(--texto2); margin-bottom: 30px; }
.grade { display: grid; gap: 16px; grid-template-columns: repeat(auto-fit, minmax(230px, 1fr)); }
.card {
    background: var(--card); border: 1px solid var(--borda); border-radius: 20px; padding: 22px;
    box-shadow: 0 0 18px rgba(168, 85, 247, .2); transition: transform .2s, box-shadow .2s;
}
.card:hover { transform: translateY(-3px); box-shadow: 0 0 28px rgba(168, 85, 247, .45); }
.card .ico {
    width: 58px; height: 58px; border-radius: 18px; display: grid; place-items: center; margin-bottom: 12px; color: #fff;
    background: linear-gradient(135deg, rgba(168, 85, 247, .9), rgba(232, 121, 249, .55));
    border: 1px solid rgba(233, 213, 255, .5); box-shadow: 0 0 20px rgba(168, 85, 247, .6), inset 0 0 12px rgba(255, 255, 255, .15);
}
.card .ico svg { width: 30px; height: 30px; filter: drop-shadow(0 0 4px rgba(255, 255, 255, .6)); }
.card h3 { margin-bottom: 6px; color: #fff; }
.card p { color: var(--texto2); }

/* passos */
.passos { display: grid; gap: 14px; counter-reset: p; }
.passo { display: flex; gap: 14px; align-items: flex-start; background: var(--card); border: 1px solid var(--borda); border-radius: 18px; padding: 18px; }
.passo::before {
    counter-increment: p; content: counter(p); flex: 0 0 42px; height: 42px; border-radius: 50%;
    display: grid; place-items: center; font-weight: 800; font-size: 1.2rem;
    background: linear-gradient(135deg, var(--roxo), var(--rosa)); box-shadow: 0 0 14px rgba(232, 121, 249, .6);
}
.passo b { display: block; color: #fff; }
.passo span { color: var(--texto2); }

/* planos */
.plano { text-align: center; position: relative; }
.plano .preco { font-size: 2rem; font-weight: 800; color: #fff; margin: 10px 0 2px; }
.plano .preco small { font-size: .9rem; color: var(--texto2); font-weight: 400; }
.plano ul { list-style: none; margin: 14px 0 18px; text-align: left; }
.plano li { padding: 7px 0; border-bottom: 1px dashed rgba(192, 132, 252, .2); color: var(--lilas2); }
.plano li::before { content: "✦ "; color: var(--rosa); }
.plano.top { border-color: var(--rosa); box-shadow: 0 0 30px rgba(232, 121, 249, .45); }
.plano .tag { position: absolute; top: -12px; left: 50%; transform: translateX(-50%); padding: 4px 12px; border-radius: 99px; font-size: .78rem; font-weight: 700; background: linear-gradient(90deg, var(--roxo), var(--rosa)); }
.nota { text-align: center; color: var(--texto2); margin-top: 16px; font-size: .92rem; }

/* faq / ajuda */
details { background: var(--card); border: 1px solid var(--borda); border-radius: 16px; margin-bottom: 12px; overflow: hidden; }
summary { cursor: pointer; padding: 16px 18px; font-weight: 700; color: #fff; list-style: none; display: flex; justify-content: space-between; gap: 10px; }
summary::-webkit-details-marker { display: none; }
summary::after { content: "+"; color: var(--rosa); font-size: 1.3rem; line-height: 1; }
details[open] summary::after { content: "–"; }
details[open] { box-shadow: 0 0 20px rgba(168, 85, 247, .35); }
.resp { padding: 0 18px 18px; color: var(--lilas2); }
.resp ol, .resp ul { padding-left: 20px; margin: 8px 0; }
.resp li { margin: 6px 0; }
.resp code { background: rgba(168, 85, 247, .18); padding: 2px 7px; border-radius: 6px; color: #fff; font-size: .92em; word-break: break-all; }
.resp .dica { margin-top: 10px; padding: 10px 12px; border-left: 4px solid var(--rosa); background: rgba(168, 85, 247, .1); border-radius: 8px; }
.busca { width: 100%; padding: 14px 16px; border-radius: 14px; border: 1px solid var(--borda); background: rgba(10, 4, 20, .8); color: #fff; font-size: 1rem; margin-bottom: 18px; }
.busca:focus { outline: none; border-color: var(--rosa); box-shadow: 0 0 0 3px rgba(232, 121, 249, .25); }
.cat { margin: 26px 0 10px; color: var(--lilas); font-size: .82rem; letter-spacing: 2px; text-transform: uppercase; }

/* rodapé + whatsapp */
footer { border-top: 1px solid var(--borda); padding: 28px 0 90px; text-align: center; color: var(--texto2); font-size: .9rem; }
.zap-off {
    position: fixed; right: 18px; bottom: 18px; z-index: 50; width: 58px; height: 58px; border-radius: 50%;
    display: grid; place-items: center; background: linear-gradient(135deg, #25d366, #128c7e);
    box-shadow: 0 0 22px rgba(37, 211, 102, .6); animation: pulso 2.5s infinite;
}
.zap svg { width: 30px; height: 30px; fill: #fff; }
@keyframes pulso { 0%, 100% { transform: scale(1) } 50% { transform: scale(1.07) } }
@media (max-width: 560px) {
    .menu .btn.sec { display: none; }
    .hero { padding-top: 46px; }

}

/* ===== layout profissional no celular: blocos lado a lado ===== */
.grade.dupla { grid-template-columns: repeat(2, 1fr); gap: 12px; }
.grade.dupla .card { padding: 18px 14px; text-align: center; display: flex; flex-direction: column; align-items: center; }
.grade.dupla .card h3 { font-size: 1rem; }
.grade.dupla .card p { font-size: .85rem; line-height: 1.4; }
@media (min-width: 900px) { .grade.dupla { grid-template-columns: repeat(4, 1fr); gap: 16px; } .grade.dupla .card { padding: 24px 18px; } }

.passos { grid-template-columns: repeat(2, 1fr); gap: 12px; }
.passo { flex-direction: column; align-items: center; text-align: center; padding: 18px 12px; }
.passo span { font-size: .85rem; }
@media (min-width: 900px) { .passos { grid-template-columns: repeat(4, 1fr); } }

/* planos: desliza pro lado */
.carrossel { display: flex; gap: 14px; overflow-x: auto; scroll-snap-type: x mandatory; padding: 16px 4px 18px; scrollbar-width: none; }
.carrossel::-webkit-scrollbar { display: none; }
.carrossel .plano { flex: 0 0 78%; scroll-snap-align: center; }
@media (min-width: 900px) { .carrossel { overflow: visible; } .carrossel .plano { flex: 1; } }
.pontos { display: flex; justify-content: center; gap: 6px; }
.pontos i { width: 8px; height: 8px; border-radius: 50%; background: rgba(192, 132, 252, .35); }
.pontos i.on { background: var(--rosa); box-shadow: 0 0 8px var(--rosa); width: 22px; border-radius: 99px; }
@media (min-width: 900px) { .pontos { display: none; } }
.passo::before { flex: none; width: 42px; height: 42px; margin-bottom: 4px; }
.passo { gap: 8px; }

/* ===== DVCLhost — FUNDO ANIMADO (imagem + raios + faíscas + névoa) ===== */
html { background: #05010b !important; touch-action: pan-x pan-y; -webkit-text-size-adjust: 100%; text-size-adjust: 100%; }
html body, html body.dark-mode { background: transparent !important; background-color: transparent !important; }
html body.dark-mode .content-wrapper, html body.dark-mode .main-footer, html body .wrapper { background: transparent !important; background-color: transparent !important; }
/* 1) imagem com zoom lento "respirando" */
html::before {
    content: ""; position: fixed; inset: -4%; z-index: -4; pointer-events: none;
    background: url("/img/dvcl-fundo.jpg") center 30% / cover no-repeat;
    animation: dvFundoZoom 45s ease-in-out infinite alternate;
    will-change: transform;
}
/* 2) escurecido pra ler (fixo, sem piscar) */
html::after {
    content: ""; position: fixed; inset: 0; z-index: -3; pointer-events: none;
    background:
        radial-gradient(ellipse 90% 55% at 50% 15%, rgba(168, 85, 247, .18), transparent 70%),
        linear-gradient(180deg, rgba(5, 1, 11, .5) 0%, rgba(5, 1, 11, .7) 45%, rgba(5, 1, 11, .85) 100%);
}
/* 3) faíscas roxas subindo */
body::before {
    content: ""; position: fixed; left: 0; right: 0; top: 0; height: 200vh; z-index: -2; pointer-events: none;
    background-image:
        radial-gradient(3px 3px at 20px 30px, #f0abfc, transparent 60%),
        radial-gradient(1.5px 1.5px at 90px 140px, #e9d5ff, transparent 60%),
        radial-gradient(3.5px 3.5px at 160px 80px, #e879f9, transparent 60%),
        radial-gradient(1.5px 1.5px at 230px 210px, #fff, transparent 60%),
        radial-gradient(2px 2px at 300px 40px, #f5d0fe, transparent 60%),
        radial-gradient(1px 1px at 60px 260px, #fff, transparent 60%),
        radial-gradient(2px 2px at 260px 300px, #a855f7, transparent 60%);
    background-size: 300px 300px;
    opacity: .95;
    animation: dvFundoFaisca 26s linear infinite;
    will-change: transform;
}
/* 4) névoa roxa andando embaixo */
body::after {
    content: ""; position: fixed; left: -50%; right: auto; top: auto; bottom: -6vh; width: 200%; height: 42vh; z-index: -1;
    pointer-events: none; opacity: .55;
    background:
        radial-gradient(ellipse 22% 60% at 15% 70%, rgba(168, 85, 247, .55), transparent 70%),
        radial-gradient(ellipse 25% 55% at 45% 80%, rgba(232, 121, 249, .35), transparent 70%),
        radial-gradient(ellipse 22% 60% at 70% 75%, rgba(124, 58, 237, .5), transparent 70%),
        radial-gradient(ellipse 20% 50% at 92% 70%, rgba(192, 132, 252, .4), transparent 70%);
    animation: dvFundoNevoa 34s ease-in-out infinite alternate;
    will-change: transform;
}
@keyframes dvFundoZoom { from { transform: scale(1); } to { transform: scale(1.04); } }
@keyframes dvFundoFaisca { from { transform: translateY(0); } to { transform: translateY(-100vh); } }
@keyframes dvFundoNevoa { from { transform: translateX(0); } to { transform: translateX(25%); } }
@media (prefers-reduced-motion: reduce) {
    html::before, html::after, body::before, body::after { animation: none !important; }
}

/* 5) EFEITOS POR CIMA DE TUDO: estrelas piscando + estrelas cadentes (não atrapalham o toque) */
body > .ih::before, body > .topo ~ main::before {
    content: ""; position: fixed; inset: 0; z-index: 2147483000; pointer-events: none;
    background-image:
        radial-gradient(1.6px 1.6px at 12% 22%, #fff, transparent 70%),
        radial-gradient(1.2px 1.2px at 78% 12%, #f5d0fe, transparent 70%),
        radial-gradient(2px 2px at 64% 58%, #fff, transparent 70%),
        radial-gradient(1.3px 1.3px at 30% 80%, #e9d5ff, transparent 70%),
        radial-gradient(1.8px 1.8px at 90% 72%, #fff, transparent 70%),
        radial-gradient(1.2px 1.2px at 46% 38%, #f0abfc, transparent 70%),
        radial-gradient(1.5px 1.5px at 6% 62%, #fff, transparent 70%),
        radial-gradient(1.4px 1.4px at 55% 92%, #e9d5ff, transparent 70%);
    background-size: 420px 520px;
    animation: dvPisca 2.8s ease-in-out infinite alternate;
}
body > .ih::after, body > .topo ~ main::after {
    content: ""; position: fixed; z-index: 2147483001; pointer-events: none;
    top: -30vh; left: -60vw; width: 220vw; height: 160vh;
    background-image:
        linear-gradient(90deg, transparent, rgba(255, 255, 255, .95) 92%, #fff),
        linear-gradient(90deg, transparent, rgba(240, 171, 252, .9) 92%, #fff),
        linear-gradient(90deg, transparent, rgba(233, 213, 255, .85) 92%, #fff);
    background-size: 170px 3px, 120px 3px, 140px 2px;
    background-position: 30% 18%, 48% 52%, 12% 80%;
    background-repeat: no-repeat;
    transform: rotate(28deg) translateX(-40%);
    animation: dvCadente 7s linear infinite;
    will-change: transform, opacity;
}
@keyframes dvPisca { from { opacity: .25; } to { opacity: .85; } }
@keyframes dvCadente {
    0% { transform: rotate(28deg) translateX(-40%); opacity: 0; }
    3% { opacity: 1; }
    22% { transform: rotate(28deg) translateX(30%); opacity: 1; }
    26%, 100% { transform: rotate(28deg) translateX(30%); opacity: 0; }
}
@media (prefers-reduced-motion: reduce) { body > .ih::before, body > .topo ~ main::before, body > .ih::after, body > .topo ~ main::after { animation: none !important; } body > .ih::after, body > .topo ~ main::after { display: none; } }
FIMDVCL
mkdir -p "$(dirname "$L/public/inicio/index.html")"
cat > "$L/public/inicio/index.html" <<'FIMDVCL'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
<title>DVCLhost — Hospedagem de bots 24h</title>
<meta name="description" content="Hospede seu bot de WhatsApp, Telegram, Discord ou seu site 24 horas. Servidor no Brasil, Pix que cai na hora e suporte de verdade.">
<meta name="theme-color" content="#07030f">
<link rel="icon" href="/storage/favicon.ico">
<link rel="stylesheet" href="/dvcl-site.css?v=4">
<style>
  .ih * { box-sizing: border-box; }
  .ih { --r: #a855f7; --rs: #e879f9; --l: #e9d5ff; --l2: #c4b5fd; --cd: rgba(20, 8, 38, .84); --bd: rgba(192, 132, 252, .35);
        color: #f3e8ff; font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif; }
  .ih a { text-decoration: none; }
  .ih-w { width: min(1120px, 92%); margin: 0 auto; }

  /* topo */
  .ih-topo { position: sticky; top: 0; z-index: 20; background: rgba(6, 2, 13, .92);
             border-bottom: 1px solid rgba(192, 132, 252, .25); }
  .ih-topo .ih-w { display: flex; align-items: center; justify-content: space-between; gap: 10px; height: 64px; }
  .ih-marca { display: flex; align-items: center; gap: 10px; color: #fff; font-weight: 900; font-size: 20px; letter-spacing: .3px; }
  .ih-marca img { width: 38px; height: 38px; border-radius: 50%; box-shadow: 0 0 16px rgba(232, 121, 249, .75); }
  .ih-marca span { color: var(--rs); }
  .ih-nav { display: flex; gap: 8px; align-items: center; }
  .ih-btn { display: inline-flex; align-items: center; justify-content: center; gap: 8px; padding: 13px 22px; border-radius: 14px; font-weight: 800;
            color: #fff; position: relative; overflow: hidden; border: 1px solid transparent; transition: transform .2s, box-shadow .2s; }
  .ih-btn.p { background: linear-gradient(90deg, #7c3aed, #c026d3); box-shadow: 0 8px 26px rgba(192, 38, 211, .45); }
  .ih-btn.p::after { content: ""; position: absolute; inset: 0; background: linear-gradient(110deg, transparent 35%, rgba(255, 255, 255, .35) 50%, transparent 65%);
                     transform: translateX(-120%); animation: ihBrilho 3.6s ease-in-out infinite; }
  .ih-btn.s { background: rgba(10, 4, 20, .6); border-color: rgba(192, 132, 252, .6); color: var(--l); }
  .ih-btn:hover { transform: translateY(-2px); }
  .ih-btn.m { padding: 9px 14px; font-size: 14px; border-radius: 12px; }
  @keyframes ihBrilho { 0%, 55% { transform: translateX(-120%); } 85%, 100% { transform: translateX(120%); } }

  /* hero */
  .ih-hero { text-align: center; padding: 34px 0 30px; }
  .ih-logo { width: min(620px, 100%); height: auto; filter: drop-shadow(0 0 26px rgba(168, 85, 247, .75)); animation: ihFlutua 6s ease-in-out infinite; }
  @keyframes ihFlutua { 50% { transform: translateY(-8px); } }
  .ih-selo { display: inline-flex; align-items: center; gap: 8px; margin: 14px 0 18px; padding: 8px 16px; border-radius: 99px; font-size: 13.5px; font-weight: 700;
             color: var(--l); background: rgba(10, 4, 20, .65); border: 1px solid var(--bd); }
  .ih-selo i { width: 9px; height: 9px; border-radius: 50%; background: #4ade80; box-shadow: 0 0 10px #4ade80; animation: ihPulso 1.6s infinite; }
  @keyframes ihPulso { 50% { opacity: .3; } }
  .ih-hero h1 { margin: 0 0 14px; font-size: clamp(30px, 6.5vw, 56px); line-height: 1.08; font-weight: 900; color: #fff; text-shadow: 0 4px 30px rgba(0, 0, 0, .6); }
  .ih-hero h1 b { background: linear-gradient(90deg, #f0abfc, #c084fc, #67e8f9); -webkit-background-clip: text; background-clip: text; color: transparent; }
  .ih-hero p { margin: 0 auto 24px; max-width: 640px; font-size: clamp(15px, 2.4vw, 18px); color: #ddd0f5; line-height: 1.6; }
  .ih-acoes { display: flex; gap: 10px; justify-content: center; flex-wrap: wrap; }
  .ih-mini { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; max-width: 640px; margin: 26px auto 0; }
  .ih-mini div { padding: 12px 6px; border-radius: 16px; background: var(--cd); border: 1px solid var(--bd); }
  .ih-mini b { display: block; font-size: 20px; }
  .ih-mini span { font-size: 12px; color: var(--l2); font-weight: 700; }

  /* seções */
  .ih-sec { padding: 46px 0; }
  .ih-tit { text-align: center; margin-bottom: 26px; }
  .ih-tit small { display: inline-block; font-size: 11px; font-weight: 900; letter-spacing: 3px; color: var(--rs); text-transform: uppercase; margin-bottom: 8px; }
  .ih-tit h2 { margin: 0 0 6px; font-size: clamp(24px, 4.5vw, 36px); font-weight: 900; color: #fff; }
  .ih-tit p { margin: 0; color: var(--l2); }

  .ih-grade { display: grid; grid-template-columns: repeat(4, 1fr); gap: 14px; }
  .ih-card { position: relative; padding: 20px 16px; border-radius: 20px; background: var(--cd); border: 1px solid var(--bd); transition: transform .25s, border-color .25s, box-shadow .25s; }
  .ih-card:hover { transform: translateY(-4px); border-color: rgba(232, 121, 249, .85); box-shadow: 0 12px 34px rgba(168, 85, 247, .35); }
  .ih-ico { width: 48px; height: 48px; border-radius: 14px; display: grid; place-items: center; font-size: 24px; margin-bottom: 12px;
            background: linear-gradient(135deg, rgba(168, 85, 247, .45), rgba(232, 121, 249, .15)); border: 1px solid rgba(232, 121, 249, .5);
            box-shadow: 0 0 18px rgba(168, 85, 247, .35); }
  .ih-card h3 { margin: 0 0 4px; font-size: 17px; color: #fff; font-weight: 800; }
  .ih-card p { margin: 0; font-size: 14px; color: var(--l2); line-height: 1.45; }

  .ih-passos { display: grid; grid-template-columns: repeat(4, 1fr); gap: 14px; counter-reset: p; }
  .ih-passo { position: relative; padding: 20px 16px 18px; border-radius: 20px; background: var(--cd); border: 1px solid var(--bd); }
  .ih-passo::before { counter-increment: p; content: counter(p); display: grid; place-items: center; width: 38px; height: 38px; margin-bottom: 10px;
                      border-radius: 50%; font-weight: 900; color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 0 16px rgba(192, 38, 211, .6); }
  .ih-passo b { display: block; color: #fff; font-size: 16px; }
  .ih-passo span { font-size: 13.5px; color: var(--l2); }

  .ih-planos { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; align-items: stretch; }
  .ih-plano { position: relative; display: flex; flex-direction: column; padding: 24px 20px; border-radius: 22px; background: var(--cd); border: 1px solid var(--bd); }
  .ih-plano.top { border: 2px solid var(--rs); background: linear-gradient(180deg, rgba(76, 29, 149, .82), rgba(20, 8, 38, .85)); box-shadow: 0 0 36px rgba(232, 121, 249, .4); }
  .ih-tag { position: absolute; top: -12px; left: 50%; transform: translateX(-50%); padding: 5px 14px; border-radius: 99px; font-size: 11px; font-weight: 900; letter-spacing: 1.5px;
            color: #fff; background: linear-gradient(90deg, #a855f7, #e879f9); box-shadow: 0 0 16px rgba(232, 121, 249, .7); white-space: nowrap; }
  .ih-plano h3 { margin: 0 0 10px; color: #fff; font-size: 20px; font-weight: 900; }
  .ih-preco { font-size: 34px; font-weight: 900; color: #fff; line-height: 1; }
  .ih-preco small { display: block; font-size: 12px; font-weight: 700; color: var(--l2); margin-top: 6px; }
  .ih-plano ul { list-style: none; margin: 18px 0 20px; padding: 0; flex: 1; }
  .ih-plano li { padding: 7px 0; color: #e9d5ff; font-size: 14.5px; border-bottom: 1px dashed rgba(192, 132, 252, .2); }
  .ih-plano li { display: flex; align-items: center; gap: 9px; }
  .ih-plano li::before { content: ""; flex: none; width: 16px; height: 16px; border-radius: 50%; background: rgba(74, 222, 128, .18) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%234ade80' stroke-width='3.4' stroke-linecap='round' stroke-linejoin='round'%3E%3Cpath d='M6 12.5l4 4L18 8'/%3E%3C/svg%3E") center / 11px no-repeat; border: 1px solid rgba(74, 222, 128, .45); }
  .ih-reais { display: inline-block; margin-top: 10px; padding: 6px 12px; border-radius: 12px; font-weight: 900; font-size: 15px;
             color: #bbf7d0; background: rgba(34, 197, 94, .14); border: 1px solid rgba(74, 222, 128, .45); }
  .ih-reais small { font-weight: 700; color: #86efac; font-size: 12px; }
  .ih-pacotes { display: grid; grid-template-columns: repeat(4, 1fr); gap: 10px; margin-top: 22px; }
  .ih-pac { text-align: center; padding: 12px 8px; border-radius: 16px; background: var(--cd); border: 1px solid var(--bd); }
  .ih-pac b { display: block; color: #fff; font-size: 17px; font-weight: 900; }
  .ih-pac span { display: block; color: var(--l2); font-size: 12px; }
  .ih-pac i { display: block; font-style: normal; margin-top: 6px; font-weight: 900; color: #facc15; font-size: 15px; }
  @media (max-width: 520px) { .ih-pacotes { grid-template-columns: repeat(2, 1fr); } }
  .ih-nota { text-align: center; margin: 18px 0 0; color: var(--l2); font-size: 13.5px; }

  .ih-cta { text-align: center; padding: 34px 20px; border-radius: 26px; border: 1px solid rgba(232, 121, 249, .6);
            background: radial-gradient(ellipse 70% 100% at 50% 0%, rgba(192, 38, 211, .4), transparent 70%), rgba(14, 5, 28, .82);
            box-shadow: 0 0 50px rgba(168, 85, 247, .35); }
  .ih-cta h2 { margin: 0 0 8px; font-size: clamp(24px, 5vw, 36px); color: #fff; font-weight: 900; }
  .ih-cta p { margin: 0 0 20px; color: #ddd0f5; }

  .ih-rod { padding: 26px 0 36px; text-align: center; color: var(--l2); font-size: 14px; border-top: 1px solid rgba(192, 132, 252, .2); margin-top: 40px;
            background: rgba(6, 2, 13, .6); }
  .ih-rod b { color: #fff; }
  .ih-rod a { color: var(--l); margin: 0 6px; }

  /* aparecer ao rolar */
  .ih-rev { opacity: 0; transform: translateY(22px); transition: opacity .7s ease, transform .7s ease; }
  .ih-rev.on { opacity: 1; transform: none; }
  @media (prefers-reduced-motion: reduce) { .ih-rev { opacity: 1; transform: none; } .ih-logo, .ih-btn.p::after { animation: none; } }

  @media (max-width: 900px) {
    .ih-grade, .ih-passos { grid-template-columns: repeat(2, 1fr); gap: 10px; }
    .ih-planos { display: flex; overflow-x: auto; scroll-snap-type: x mandatory; gap: 12px; padding: 16px 4% 8px; margin: 0 -4%; scrollbar-width: none; }
    .ih-planos::-webkit-scrollbar { display: none; }
    .ih-plano { flex: 0 0 78%; scroll-snap-align: center; }
  }
  @media (max-width: 520px) {
    .ih-topo .ih-w { height: 58px; }
    .ih-marca { font-size: 17px; } .ih-marca img { width: 32px; height: 32px; }
    .ih-nav .so-pc { display: none; }
    .ih-hero { padding-top: 22px; }
    .ih-acoes .ih-btn { flex: 1 1 100%; }
    .ih-mini b { font-size: 18px; } .ih-mini span { font-size: 11px; }
    .ih-sec { padding: 34px 0; }
    .ih-card { padding: 14px 12px; border-radius: 16px; }
    .ih-ico { width: 40px; height: 40px; font-size: 20px; margin-bottom: 8px; }
    .ih-card h3 { font-size: 15px; } .ih-card p { font-size: 12.5px; }
    .ih-passo { padding: 14px 12px; border-radius: 16px; } .ih-passo b { font-size: 14.5px; } .ih-passo span { font-size: 12.5px; }
    .ih-passo::before { width: 32px; height: 32px; }
  }

  /* ícones (sem emoji) */
  .ih-btn svg { width: 18px; height: 18px; flex: none; }
  .ih-ico { color: #f5d0fe; }
  .ih-ico svg { width: 24px; height: 24px; }
  .ih-card code { display: inline-block; margin-top: 10px; padding: 3px 8px; border-radius: 7px; font: 600 11.5px/1.4 ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace;
                  color: #a5f3fc; background: rgba(8, 47, 73, .45); border: 1px solid rgba(103, 232, 249, .25); }
  .ih-tag { display: inline-flex; align-items: center; gap: 5px; }
  .ih-tag svg { width: 12px; height: 12px; fill: currentColor; }
  .ih-h2i { display: inline-flex; align-items: center; gap: 9px; font-size: 22px !important; }
  .ih-h2i svg { width: 24px; height: 24px; color: #facc15; }
  .ih-mini div { display: flex; flex-direction: column; align-items: center; gap: 6px; }
  .ih-mini svg { width: 22px; height: 22px; color: #e879f9; filter: drop-shadow(0 0 6px rgba(232, 121, 249, .6)); }

  /* terminal de exemplo no topo */
  .ih-term { max-width: 640px; margin: 28px auto 0; text-align: left; border-radius: 18px; overflow: hidden;
             background: rgba(5, 2, 12, .92); border: 1px solid rgba(192, 132, 252, .4);
             box-shadow: 0 24px 60px rgba(0, 0, 0, .55), 0 0 40px rgba(168, 85, 247, .28), inset 0 1px 0 rgba(255, 255, 255, .06); }
  .ih-term-bar { display: flex; align-items: center; gap: 6px; padding: 10px 14px; background: rgba(255, 255, 255, .04); border-bottom: 1px solid rgba(192, 132, 252, .18); }
  .ih-term-bar > i { width: 10px; height: 10px; border-radius: 50%; background: #f87171; }
  .ih-term-bar > i:nth-child(2) { background: #facc15; } .ih-term-bar > i:nth-child(3) { background: #4ade80; }
  .ih-term-bar span { margin-left: 8px; font: 600 12px ui-monospace, Menlo, Consolas, monospace; color: #a993cf; }
  .ih-term-bar em { margin-left: auto; display: inline-flex; align-items: center; gap: 6px; font-style: normal; font: 800 10.5px system-ui, sans-serif; letter-spacing: 1px;
                    color: #86efac; padding: 3px 9px; border-radius: 99px; background: rgba(34, 197, 94, .12); border: 1px solid rgba(74, 222, 128, .35); }
  .ih-term-bar em b { width: 7px; height: 7px; border-radius: 50%; background: #4ade80; box-shadow: 0 0 8px #4ade80; animation: ihPulso 1.6s infinite; }
  .ih-term-cod { padding: 14px 16px 12px; font: 500 13px/1.75 ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace; color: #e2e8f0; min-height: 168px; }
  .ih-term-cod .l { white-space: nowrap; overflow: hidden; opacity: 0; animation: ihLinha 9s infinite; }
  .ih-term-cod .l:nth-child(2) { animation-delay: .9s; } .ih-term-cod .l:nth-child(3) { animation-delay: 1.8s; }
  .ih-term-cod .l:nth-child(4) { animation-delay: 2.9s; } .ih-term-cod .l:nth-child(5) { animation-delay: 3.6s; } .ih-term-cod .l:nth-child(6) { animation-delay: 4.3s; }
  @keyframes ihLinha { 0% { opacity: 0; transform: translateX(-6px); } 4%, 88% { opacity: 1; transform: none; } 96%, 100% { opacity: 0; } }
  .ih-term-cod .pr { color: #c084fc; font-weight: 700; } .ih-term-cod .dm { color: #64748b; }
  .ih-term-cod .ok { color: #4ade80; font-weight: 700; } .ih-term-cod .ac { color: #f0abfc; font-weight: 700; }
  .ih-term-cod .cur { display: inline-block; width: 8px; height: 15px; vertical-align: -2px; background: #e879f9; animation: ihPulso 1s steps(1) infinite; }
  .ih-term-st { display: grid; grid-template-columns: repeat(3, 1fr); gap: 1px; background: rgba(192, 132, 252, .15); border-top: 1px solid rgba(192, 132, 252, .18); }
  .ih-term-st div { padding: 10px 14px 11px; background: rgba(8, 3, 18, .96); }
  .ih-term-st small { display: block; font-size: 10px; font-weight: 800; letter-spacing: 1.4px; text-transform: uppercase; color: #8e7bb5; }
  .ih-term-st b { display: block; margin: 2px 0 6px; font-size: 15px; color: #fff; }
  .ih-term-st span { display: block; height: 4px; border-radius: 9px; background: rgba(192, 132, 252, .15); overflow: hidden; }
  .ih-term-st span i { display: block; height: 100%; border-radius: 9px; background: linear-gradient(90deg, #a855f7, #e879f9); }
  @media (max-width: 520px) {
    .ih-term { margin-top: 22px; border-radius: 15px; }
    .ih-term-cod { font-size: 11.2px; padding: 12px 12px 10px; min-height: 140px; }
    .ih-term-st div { padding: 8px 10px 9px; } .ih-term-st b { font-size: 13px; }
    .ih-card code { font-size: 10.5px; }
  }
  @media (prefers-reduced-motion: reduce) { .ih-term-cod .l { animation: none; opacity: 1; } }
</style>
</head>
<body>
<div class="ih">

<header class="ih-topo">
  <div class="ih-w">
    <a class="ih-marca" href="/"><img src="/storage/icon.png" alt=""><b>DVCL<span>host</span></b></a>
    <nav class="ih-nav">
      <a class="ih-btn s m so-pc" href="/ajuda/">Ajuda</a>
      <a class="ih-btn s m" href="/login">Entrar</a>
      <a class="ih-btn p m" href="/register">Criar conta</a>
    </nav>
  </div>
</header>

<main>
  <section class="ih-hero ih-w">
    <img class="ih-logo" src="/img/dvcl-banner.webp" alt="DVCLhost — Hospedagem de bots 24 horas" width="900" height="300">
    <div><span class="ih-selo"><i></i>Servidor no Brasil • online 24 horas</span></div>
    <h1>Seu bot <b>ligado 24h</b>,<br>sem depender do celular</h1>
    <p>Hospede bot de WhatsApp, Telegram, Discord ou o seu site. Crie a conta, compre DVCLcoins no Pix e ligue o bot em poucos minutos.</p>
    <div class="ih-acoes">
      <a class="ih-btn p" href="/register"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 19c-1-3 0-6 2-8l6-6c2-2 5-2 7-2 0 2 0 5-2 7l-6 6c-2 2-5 3-8 2z"/><path d="M9 15l-3 3M14 9.5a1.5 1.5 0 1 0 0-.01"/><path d="M7 11l-3-1 3-3h4M13 17l1 3 3-3v-4"/></svg>Criar conta grátis</a>
      <a class="ih-btn s" href="#planos"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 2 3 7l9 5 9-5-9-5z"/><path d="M3 12l9 5 9-5M3 17l9 5 9-5"/></svg>Ver planos</a>
    </div>
    <div class="ih-term ih-rev" aria-hidden="true">
      <div class="ih-term-bar"><i></i><i></i><i></i><span>terminal • meu-bot</span><em><b></b>ONLINE</em></div>
      <div class="ih-term-cod">
        <div class="l"><span class="pr">dvcl@host</span><span class="dm">:~/meu-bot$</span> npm start</div>
        <div class="l"><span class="dm">&gt;</span> instalando pacotes <span class="ok">pronto</span></div>
        <div class="l"><span class="dm">&gt;</span> conectando ao WhatsApp<span class="dm">...</span></div>
        <div class="l"><span class="ok">[OK]</span> bot conectado <span class="dm">•</span> <span class="ac">Nagatoro</span></div>
        <div class="l"><span class="ok">[OK]</span> online 24h <span class="dm">•</span> servidor no Brasil</div>
        <div class="l"><span class="pr">dvcl@host</span><span class="dm">:~/meu-bot$</span> <span class="cur"></span></div>
      </div>
      <div class="ih-term-st">
        <div><small>CPU</small><b>1,4%</b><span><i style="width:14%"></i></span></div>
        <div><small>RAM</small><b>312 MB</b><span><i style="width:31%"></i></span></div>
        <div><small>Ligado há</small><b>27 dias</b><span><i style="width:90%"></i></span></div>
      </div>
    </div>
    <div class="ih-mini">
      <div><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M13 2 4 14h7l-1 8 9-12h-7z"/></svg><span>Pix na hora</span></div>
      <div><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/><path d="M9 12l2 2 4-4"/></svg><span>Bot isolado</span></div>
      <div><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="6" y="2" width="12" height="20" rx="3"/><path d="M11 18h2"/></svg><span>Painel no celular</span></div>
    </div>
  </section>

  <section class="ih-sec" id="tipos">
    <div class="ih-w">
      <div class="ih-tit ih-rev"><small>Hospedagem</small><h2>O que você pode hospedar</h2><p>Na hora de criar o servidor, você escolhe uma opção</p></div>
      <div class="ih-grade">
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="8" width="16" height="12" rx="3"/><path d="M12 8V4M9 4h6"/><circle cx="9" cy="13.5" r="1.4"/><circle cx="15" cy="13.5" r="1.4"/><path d="M9.5 17.3h5"/></svg></div><h3>Bot Pronto</h3><p>Escolhe o bot, conecta o número e pronto.</p><code>3 bots prontos</code></div>
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M21 8 12 3 3 8v8l9 5 9-5z"/><path d="M3 8l9 5 9-5M12 13v8"/></svg></div><h3>Meu Próprio Bot</h3><p>Cola o link do GitHub ou sobe o ZIP.</p><code>node index.js</code></div>
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M22 3 2 10.5l7.5 3L12.5 21 22 3Z"/><path d="m9.5 13.5 5.5-5.5"/></svg></div><h3>Telegram e Discord</h3><p>Node.js ou Python ligado 24 horas.</p><code>python main.py</code></div>
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3.2 3.6 3.2 14.4 0 18M12 3c-3.2 3.6-3.2 14.4 0 18"/></svg></div><h3>Hospedar Site</h3><p>HTML ou Node.js no ar em minutos.</p><code>index.html</code></div>
      </div>
    </div>
  </section>

  <section class="ih-sec" id="como">
    <div class="ih-w">
      <div class="ih-tit ih-rev"><small>Simples</small><h2>Como funciona</h2><p>Em 4 passos o seu bot está no ar</p></div>
      <div class="ih-passos">
        <div class="ih-passo ih-rev"><b>Crie sua conta</b><span>Grátis, em 1 minuto.</span></div>
        <div class="ih-passo ih-rev"><b>Compre DVCLcoins</b><span>No Pix, cai na hora.</span></div>
        <div class="ih-passo ih-rev"><b>Crie o servidor</b><span>Escolha o tipo e o plano.</span></div>
        <div class="ih-passo ih-rev"><b>Ligue o bot</b><span>Aperte Ligar e conecte.</span></div>
      </div>
    </div>
  </section>

  <section class="ih-sec" id="planos">
    <div class="ih-w">
      <div class="ih-tit ih-rev"><small>Planos</small><h2>Escolha o seu plano</h2><p id="planosSub">Você paga em DVCLcoins. Ao lado de cada plano está quanto dá em reais.</p></div>
      <div class="ih-planos" id="planosLista">
        <div class="ih-plano">
          <h3>Bot Start</h3>
          <div class="ih-preco">1.000<small>DVCLcoins por mês</small></div><div><span class="ih-reais">≈ R$ 10,00 <small>por mês</small></span></div>
          <ul><li>512 MB de RAM</li><li>3 GB de disco</li><li>1 backup</li><li>Ideal pra 1 bot simples</li></ul>
          <a class="ih-btn s" href="/register">Começar</a>
        </div>
        <div class="ih-plano top">
          <span class="ih-tag"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m12 3 2.7 5.6 6.1.9-4.4 4.3 1 6.1L12 17l-5.4 2.9 1-6.1-4.4-4.3 6.1-.9z"/></svg>MAIS ESCOLHIDO</span>
          <h3>Bot Pro</h3>
          <div class="ih-preco">1.800<small>DVCLcoins por mês</small></div><div><span class="ih-reais">≈ R$ 18,00 <small>por mês</small></span></div>
          <ul><li>1 GB de RAM</li><li>6 GB de disco</li><li>1 backup</li><li>Bot completo com mídia e jogos</li></ul>
          <a class="ih-btn p" href="/register">Começar</a>
        </div>
        <div class="ih-plano">
          <h3>Bot Ultra</h3>
          <div class="ih-preco">3.000<small>DVCLcoins por mês</small></div><div><span class="ih-reais">≈ R$ 30,00 <small>por mês</small></span></div>
          <ul><li>2 GB de RAM</li><li>12 GB de disco</li><li>1 backup</li><li>Bot pesado ou vários números</li></ul>
          <a class="ih-btn s" href="/register">Começar</a>
        </div>
      </div>
      <div class="ih-tit ih-rev" style="margin:34px 0 0"><h2 class="ih-h2i"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="9" r="6"/><path d="M18.1 10.4A6 6 0 1 1 10.4 18.1M9 6.5v5"/></svg>Pacotes de DVCLcoins</h2><p>Compre no Pix e use pra pagar os planos</p></div>
      <div class="ih-pacotes" id="pacotesLista"></div>
      <p class="ih-nota">Valores puxados direto da Loja, sempre atualizados.</p>
    </div>
  </section>

  <section class="ih-sec" id="vantagens">
    <div class="ih-w">
      <div class="ih-tit ih-rev"><small>Diferenciais</small><h2>Por que a DVCLhost</h2><p>Feita por quem cria bot, pra quem tem bot</p></div>
      <div class="ih-grade">
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M13 2 4 14h7l-1 8 9-12h-7z"/></svg></div><h3>Pix que cai na hora</h3><p>Pagou, as moedas caem sozinhas.</p></div>
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="3" width="20" height="14" rx="2"/><path d="M6 8l3 2.5L6 13M11 13h5M8 21h8M12 17v4"/></svg></div><h3>Painel completo</h3><p>Terminal, arquivos e backups no celular.</p></div>
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="11" width="16" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4M12 15v2"/></svg></div><h3>Seguro</h3><p>HTTPS e cada bot isolado.</p></div>
        <div class="ih-card ih-rev"><div class="ih-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/><path d="M8 9h8M8 13h5"/></svg></div><h3>Suporte de verdade</h3><p>Gente de verdade respondendo.</p></div>
      </div>
    </div>
  </section>

  <section class="ih-sec">
    <div class="ih-w">
      <div class="ih-cta ih-rev">
        <h2>Bora colocar seu bot no ar?</h2>
        <p>Crie a conta agora e tenha o seu bot rodando ainda hoje.</p>
        <div class="ih-acoes">
          <a class="ih-btn p" href="/register"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 19c-1-3 0-6 2-8l6-6c2-2 5-2 7-2 0 2 0 5-2 7l-6 6c-2 2-5 3-8 2z"/><path d="M9 15l-3 3M14 9.5a1.5 1.5 0 1 0 0-.01"/><path d="M7 11l-3-1 3-3h4M13 17l1 3 3-3v-4"/></svg>Criar conta</a>
          <a class="ih-btn s" href="/ajuda/"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 4h7a3 3 0 0 1 3 3v13a2 2 0 0 0-2-2H2z"/><path d="M22 4h-7a3 3 0 0 0-3 3v13a2 2 0 0 1 2-2h8z"/></svg>Central de ajuda</a>
        </div>
      </div>
    </div>
  </section>
</main>

<footer class="ih-rod">
  <div class="ih-w">
    <p><b>DVCLhost</b> • by DOCTOR VALEYARD</p>
    <p><a href="/ajuda/">Ajuda</a>•<a href="/login">Entrar</a>•<a href="/register">Criar conta</a></p>
  </div>
</footer>

</div>
<script>
  // aparecer ao rolar
  const io = 'IntersectionObserver' in window ? new IntersectionObserver((es) => es.forEach(e => { if (e.isIntersecting) { e.target.classList.add('on'); io.unobserve(e.target); } }), { threshold: .12 }) : null;
  document.querySelectorAll('.ih-rev').forEach((el, i) => { el.style.transitionDelay = (i % 4) * 70 + 'ms'; io ? io.observe(el) : el.classList.add('on'); });
  // planos no celular: abre no do meio
  const lista = document.getElementById('planosLista');
  if (getComputedStyle(lista).overflowX === 'auto') { const c = lista.children[1]; lista.scrollLeft = c.offsetLeft - (lista.clientWidth - c.clientWidth) / 2; }
  // planos e pacotes de verdade, direto da loja
  const fmt = (n, d = 0) => Number(n).toLocaleString('pt-BR', { minimumFractionDigits: d, maximumFractionDigits: d });
  const real = (n) => 'R$ ' + fmt(n, 2);
  const tam = (mb) => mb >= 1024 ? fmt(mb / 1024, mb % 1024 ? 1 : 0) + ' GB' : mb + ' MB';
  fetch('/dvcl-planos.php', { cache: 'no-store' }).then(r => r.ok ? r.json() : Promise.reject()).then(d => {
    if (!d.planos || !d.planos.length) return;
    const m = d.moeda || 'DVCLcoins', topo = d.planos.length >= 3 ? 1 : -1;
    lista.innerHTML = d.planos.map((p, i) => `
      <div class="ih-plano${i === topo ? ' top' : ''}">
        ${i === topo ? '<span class="ih-tag"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="m12 3 2.7 5.6 6.1.9-4.4 4.3 1 6.1L12 17l-5.4 2.9 1-6.1-4.4-4.3 6.1-.9z"/></svg>MAIS ESCOLHIDO</span>' : ''}
        <h3>${p.nome}</h3>
        <div class="ih-preco">${fmt(p.moedas)}<small>${m} por ${p.periodo}</small></div>
        ${p.reais != null ? `<div><span class="ih-reais">≈ ${real(p.reais)} <small>por ${p.periodo}</small></span></div>` : ''}
        <ul>
          <li>${p.ram ? tam(p.ram) + ' de RAM' : 'RAM ilimitada'}</li>
          <li>${p.disco ? tam(p.disco) + ' de disco' : 'Disco ilimitado'}</li>
          <li>${p.cpu ? fmt(p.cpu / 100, p.cpu % 100 ? 1 : 0) + ' vCPU' : 'CPU ilimitada'}</li>
          <li>${p.backups} backup${p.backups == 1 ? '' : 's'}</li>
        </ul>
        <a class="ih-btn ${i === topo ? 'p' : 's'}" href="/register">Começar</a>
      </div>`).join('');
    if (d.porMoeda) document.getElementById('planosSub').textContent = `Você paga em ${m}: 1.000 ${m} = ${real(d.porMoeda * 1000)}. Ao lado de cada plano está quanto dá em reais.`;
    if (getComputedStyle(lista).overflowX === 'auto' && lista.children[1]) { const c = lista.children[1]; lista.scrollLeft = c.offsetLeft - (lista.clientWidth - c.clientWidth) / 2; }
    if (d.pacotes && d.pacotes.length) document.getElementById('pacotesLista').innerHTML = d.pacotes.map(p =>
      `<div class="ih-pac"><b>${fmt(p.moedas)}</b><span>${m}</span><i>${real(p.reais)}</i></div>`).join('');
  }).catch(() => {
    document.getElementById('pacotesLista').innerHTML = [[1000, 10], [2000, 19], [5500, 45], [11500, 85]].map(([q, v]) =>
      `<div class="ih-pac"><b>${fmt(q)}</b><span>DVCLcoins</span><i>${real(v)}</i></div>`).join('');
  });
</script>
</body>
</html>
FIMDVCL
mkdir -p "$(dirname "$L/public/dvcl-planos.php")"
cat > "$L/public/dvcl-planos.php" <<'FIMDVCL'
<?php
// DVCLhost — planos e pacotes de verdade (direto da loja) pra página inicial. Só leitura, guarda 2 minutos.
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: public, max-age=120');
$cache = sys_get_temp_dir() . '/dvcl-planos.json';
if (is_file($cache) && time() - filemtime($cache) < 120) { readfile($cache); exit; }

try {
    require __DIR__ . '/../vendor/autoload.php';
    $app = require __DIR__ . '/../bootstrap/app.php';
    $app->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap();

    $nome = app(App\Settings\GeneralSettings::class)->credits_display_name ?: 'DVCLcoins';
    $pacotes = App\Models\ShopProduct::where('disabled', false)->where('type', 'Credits')->orderBy('price')->get()
        ->map(fn ($p) => ['moedas' => $p->quantity / 1000, 'reais' => $p->price / 1000, 'nome' => $p->display])->values();
    // quanto vale 1 moeda em reais: pelo pacote mais simples (o de menor quantidade)
    $base = $pacotes->sortBy('moedas')->first();
    $porMoeda = ($base && $base['moedas'] > 0) ? $base['reais'] / $base['moedas'] : null;

    $periodo = ['monthly' => 'mês', 'weekly' => 'semana', 'daily' => 'dia', 'hourly' => 'hora',
                'quarterly' => '3 meses', 'half-annually' => '6 meses', 'annually' => 'ano'];
    $planos = App\Models\Product::where('disabled', false)->orderBy('price')->get()->map(function ($p) use ($periodo, $porMoeda) {
        $moedas = $p->price / 1000;
        return [
            'nome' => $p->name,
            'descricao' => $p->description,
            'moedas' => $moedas,
            'reais' => $porMoeda ? round($moedas * $porMoeda, 2) : null,
            'periodo' => $periodo[$p->billing_period] ?? $p->billing_period,
            'ram' => (int) $p->memory,
            'disco' => (int) $p->disk,
            'cpu' => (int) $p->cpu,
            'backups' => (int) $p->backups,
        ];
    })->values();

    $json = json_encode(['moeda' => $nome, 'porMoeda' => $porMoeda, 'planos' => $planos, 'pacotes' => $pacotes],
                        JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    @file_put_contents($cache, $json);
    echo $json;
} catch (Throwable $e) {
    http_response_code(503);
    echo json_encode(['erro' => 'indisponivel']);
}
FIMDVCL
mkdir -p "$(dirname "$L/public/ajuda/index.html")"
cat > "$L/public/ajuda/index.html" <<'FIMDVCL'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no">
<title>Central de ajuda — DVCLhost</title>
<meta name="theme-color" content="#07030f">
<link rel="icon" href="/storage/favicon.ico">
<link rel="stylesheet" href="/dvcl-site.css?v=4">
</head>
<body>

<header class="topo">
  <div class="wrap">
    <a class="marca" href="/"><img src="/storage/icon.png" alt=""><b>DVCL<span>host</span></b></a>
    <nav class="menu">
      <a class="btn sec peq" href="/">Início</a>
      <a class="btn peq" href="/home">Minha conta</a>
    </nav>
  </div>
</header>

<main class="wrap" style="padding:40px 0">
  <h2>Central de ajuda</h2>
  <p class="sub">Tutoriais passo a passo. Não achou? Abra um ticket em Menu ☰ → Suporte.</p>
  <input class="busca" id="busca" type="search" placeholder="Pesquisar (ex: pix, zip, número, site...)">

  <div class="cat">Começando</div>

  <details><summary>Como criar minha conta?</summary><div class="resp">
    <ol>
      <li>Toque em <b>Criar conta</b> no topo do site.</li>
      <li>Coloque seu nome, e-mail e uma senha.</li>
      <li>Pronto! Você já entra no seu painel.</li>
    </ol>
    <div class="dica">Use um e-mail que você acessa: ele serve pra recuperar a senha.</div>
  </div></details>

  <details><summary>Como comprar DVCLcoins (Pix ou cartão)?</summary><div class="resp">
    <ol>
      <li>No menu, toque em <b>Loja</b>.</li>
      <li>Escolha o pacote de DVCLcoins e toque em <b>Comprar</b>.</li>
      <li>Escolha <b>Mercado Pago</b> e pague com Pix ou cartão.</li>
      <li>Quando o pagamento for aprovado, as DVCLcoins entram sozinhas na sua conta.</li>
    </ol>
    <div class="dica">Pagou e não caiu em até 10 minutos? Abra um ticket na categoria <b>Pagamento</b> com o comprovante.</div>
  </div></details>

  <details><summary>Como criar meu servidor?</summary><div class="resp">
    <ol>
      <li>Vá em <b>Servidores → Criar servidor</b>.</li>
      <li>Dê um nome (só pra você reconhecer).</li>
      <li>Escolha o tipo: <b>Bot Pronto</b>, <b>Meu Próprio Bot</b>, <b>Telegram e Discord</b> ou <b>Hospedar Site</b>.</li>
      <li>Escolha o plano e toque em <b>Criar</b>.</li>
      <li>Depois toque em <b>Gerenciar</b> pra abrir o painel do seu servidor.</li>
    </ol>
    <div class="dica">O plano é cobrado em DVCLcoins todo mês. Se as moedas acabarem, o servidor é pausado até você recarregar.</div>
  </div></details>

  <div class="cat">Bots de WhatsApp</div>

  <details><summary>Como subir o meu bot (arquivo ZIP)?</summary><div class="resp">
    <ol>
      <li>No painel do servidor, vá em <b>Files</b> (Arquivos).</li>
      <li>Toque em <b>Upload</b> e mande o ZIP do seu bot.</li>
      <li>Toque nos <b>três pontinhos</b> do ZIP e escolha <b>Unarchive</b> (extrair).</li>
      <li>Se o bot ficou dentro de uma pasta, entre nela, selecione tudo e use <b>Move</b> pra tirar da pasta (os arquivos têm que ficar soltos).</li>
      <li>Vá em <b>Startup</b> e coloque em <b>Arquivo principal</b> o nome do arquivo que liga o bot (ex: <code>index.js</code>).</li>
      <li>Volte no <b>Console</b> e toque em <b>Start</b>.</li>
    </ol>
    <div class="dica">Não precisa mandar a pasta <code>node_modules</code>: o servidor instala tudo sozinho pelo <code>package.json</code>.</div>
  </div></details>

  <details><summary>Como conectar o número no bot?</summary><div class="resp">
    <ol>
      <li>Ligue o bot e olhe o <b>Console</b>.</li>
      <li>Se o bot pedir o número, digite na caixa <b>Type a command</b> o número com DDD (ex: <code>5516999999999</code>) e dê Enter.</li>
      <li>Vai aparecer um <b>código de pareamento</b>.</li>
      <li>No WhatsApp do número do bot: <b>Aparelhos conectados → Conectar aparelho → Conectar com número de telefone</b> e digite o código.</li>
    </ol>
    <div class="dica">Mensagens como <code>No session found to decrypt message</code> logo depois de conectar são normais e somem sozinhas.</div>
  </div></details>

  <details><summary>Como usar um Bot Pronto?</summary><div class="resp">
    <ol>
      <li>Ao criar o servidor, escolha <b>Bot Pronto</b> e o bot que você quer.</li>
      <li>Abra o <b>Console</b> e espere a instalação (1 a 2 minutos).</li>
      <li>Toque em <b>Start</b> e conecte seu número.</li>
    </ol>
    <div class="dica">Bot Pronto se atualiza sozinho sempre que reinicia.</div>
  </div></details>

  <details><summary>Meu bot está no GitHub. Como uso?</summary><div class="resp">
    <ol>
      <li>No painel do servidor, vá em <b>Startup</b>.</li>
      <li>Cole o link em <b>Link do GitHub</b>. Se o repositório for privado, preencha <b>Usuário Git</b> e <b>Token Git</b>.</li>
      <li>Em <b>Settings</b>, toque em <b>Reinstall Server</b> pra baixar.</li>
      <li>Quer que ele baixe as atualizações sozinho? Coloque <code>1</code> em <b>Atualizar sozinho</b>.</li>
    </ol>
  </div></details>

  <details><summary>O bot desliga ou reinicia sozinho</summary><div class="resp">
    <ul>
      <li>Olhe a <b>Memory</b> no Console. Se estiver no limite do plano, o bot reinicia. Faça upgrade pra um plano maior.</li>
      <li>Leia as últimas linhas do Console: geralmente o erro aparece lá.</li>
      <li>Não resolveu? Abra um ticket e mande um print do Console.</li>
    </ul>
  </div></details>

  <div class="cat">Telegram, Discord e Python</div>

  <details><summary>Como subir um bot de Telegram ou Discord?</summary><div class="resp">
    <ol>
      <li>Crie o servidor em <b>Telegram e Discord</b> e escolha Node.js ou Python.</li>
      <li>Suba o ZIP em <b>Files</b> e extraia (igual o bot de WhatsApp).</li>
      <li>Coloque o token do bot no arquivo de configuração do seu bot.</li>
      <li>Em <b>Startup</b>, confira o arquivo principal (<code>index.js</code> ou <code>main.py</code>) e dê <b>Start</b>.</li>
    </ol>
    <div class="dica">Python: deixe as bibliotecas no <code>requirements.txt</code> que o servidor instala sozinho.</div>
  </div></details>

  <div class="cat">Sites</div>

  <details><summary>Como colocar meu site no ar?</summary><div class="resp">
    <ol>
      <li>Crie o servidor em <b>Hospedar Site → Site HTML</b>.</li>
      <li>Em <b>Files</b>, entre na pasta <code>site</code> e suba os arquivos (ou o ZIP e extraia).</li>
      <li>O arquivo principal tem que se chamar <code>index.html</code>.</li>
      <li>Dê <b>Start</b>. O endereço do site é o que aparece em <b>Address</b> no Console (ex: <code>http://IP:3005</code>).</li>
    </ol>
    <div class="dica">Site em Node.js (Express): use a porta <code>process.env.SERVER_PORT</code> no seu código.</div>
  </div></details>

  <div class="cat">Conta e pagamento</div>

  <details><summary>Esqueci minha senha</summary><div class="resp">
    <p>Na tela de login, toque em <b>Esqueci minha senha</b>. Se não chegar o e-mail, peça ajuda pelo suporte que a gente troca pra você.</p>
  </div></details>

  <details><summary>Minhas DVCLcoins acabaram. O que acontece?</summary><div class="resp">
    <p>O servidor é <b>pausado</b> (não é apagado). É só comprar mais DVCLcoins que ele volta a funcionar.</p>
  </div></details>

  <details><summary>Como abrir um ticket de suporte?</summary><div class="resp">
    <ol>
      <li>Toque no menu <b>☰</b> e depois em <b>Suporte</b> → <b>Novo ticket</b>.</li>
      <li>Escolha a categoria, escreva o problema e, se for de um servidor, selecione qual.</li>
      <li>A gente recebe na hora e responde por ali mesmo.</li>
    </ol>
  </div></details>

  <div class="card" style="text-align:center;margin-top:26px">
    <h3>Ainda com dúvida?</h3>
    <p style="margin:6px 0 14px">Abra um ticket. Respondemos rapidinho.</p>
    <div class="acoes">
      <a class="btn" href="/ticket/new">Abrir ticket</a>
    </div>
  </div>
</main>

<footer><div class="wrap"><p><b>DVCLhost</b> • by DOCTOR VALEYARD</p></div></footer>


<script>
  // busca: mostra só as perguntas que têm o texto digitado
  const busca = document.getElementById('busca');
  const itens = [...document.querySelectorAll('main details')];
  busca.addEventListener('input', () => {
    const t = busca.value.trim().toLowerCase();
    itens.forEach(d => {
      const achou = !t || d.textContent.toLowerCase().includes(t);
      d.style.display = achou ? '' : 'none';
      if (t && achou) d.open = true;
    });
    document.querySelectorAll('.cat').forEach(c => {
      let n = c.nextElementSibling, algum = false;
      while (n && n.tagName === 'DETAILS') { if (n.style.display !== 'none') algum = true; n = n.nextElementSibling; }
      c.style.display = algum ? '' : 'none';
    });
  });
</script>
</body>
</html>
FIMDVCL
mkdir -p "$(dirname "$L/themes/DVCL/views/store/index.blade.php")"
cat > "$L/themes/DVCL/views/store/index.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
<style>
    .dvs { padding: 6px 4px 30px; position: relative; z-index: 2; }
    .dvs-hero {
        position: relative; overflow: hidden; border-radius: 22px; padding: 26px 22px 22px;
        background:
            radial-gradient(ellipse 80% 120% at 100% 0%, rgba(232, 121, 249, .35), transparent 60%),
            radial-gradient(ellipse 60% 90% at 0% 100%, rgba(103, 232, 249, .16), transparent 60%),
            linear-gradient(135deg, #1b0a33, #0c0418 70%);
        border: 1px solid rgba(192, 132, 252, .55);
        box-shadow: 0 0 40px rgba(168, 85, 247, .35), inset 0 0 0 1px rgba(255, 255, 255, .04);
    }
    .dvs-hero::after {
        content: ""; position: absolute; right: -40px; top: -40px; width: 200px; height: 200px; border-radius: 50%;
        background: radial-gradient(circle, rgba(250, 204, 21, .28), transparent 65%); pointer-events: none;
    }
    .dvs-tag { display: inline-flex; align-items: center; gap: 6px; font-size: 11px; font-weight: 800; letter-spacing: 2px;
        color: #f5d0fe; background: rgba(168, 85, 247, .22); border: 1px solid rgba(232, 121, 249, .5);
        padding: 5px 12px; border-radius: 99px; text-transform: uppercase; }
    .dvs-hero h1 { margin: 14px 0 6px; font-size: 30px; font-weight: 900; line-height: 1.1; color: #fff;
        text-shadow: 0 0 22px rgba(232, 121, 249, .65); }
    .dvs-hero h1 span { background: linear-gradient(90deg, #facc15, #f472b6, #c084fc); -webkit-background-clip: text; background-clip: text; color: transparent; }
    .dvs-hero p { margin: 0 0 18px; color: #d8c7f5; font-size: 15px; max-width: 560px; }
    .dvs-saldo { display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
    .dvs-chip { display: inline-flex; align-items: center; gap: 10px; padding: 10px 16px; border-radius: 14px;
        background: rgba(7, 3, 15, .6); border: 1px solid rgba(192, 132, 252, .45); }
    .dvs-chip small { display: block; font-size: 10px; letter-spacing: 1.5px; color: #c4b5fd; text-transform: uppercase; font-weight: 700; }
    .dvs-chip b { font-size: 20px; color: #fff; font-weight: 900; }
    .dvs-moeda { width: 34px; height: 34px; border-radius: 50%; display: grid; place-items: center; font-size: 17px; flex: none;
        background: radial-gradient(circle at 35% 30%, #fef08a, #facc15 45%, #b45309); color: #7c2d12;
        box-shadow: 0 0 14px rgba(250, 204, 21, .7); }
    .dvs-btn-cod { display: inline-flex; align-items: center; gap: 8px; padding: 12px 16px; border-radius: 14px; font-weight: 800;
        color: #fff !important; background: rgba(168, 85, 247, .18); border: 1px dashed rgba(232, 121, 249, .8); cursor: pointer; }
    .dvs-btn-cod:hover { background: rgba(168, 85, 247, .35); }

    .dvs-passos { display: grid; grid-template-columns: repeat(3, 1fr); gap: 10px; margin: 16px 0 22px; }
    .dvs-passo { text-align: center; padding: 14px 8px; border-radius: 16px; background: rgba(22, 10, 40, .78); border: 1px solid rgba(192, 132, 252, .28); }
    .dvs-passo i { font-style: normal; font-size: 24px; display: block; margin-bottom: 4px; }
    .dvs-passo b { display: block; color: #fff; font-size: 13px; }
    .dvs-passo span { color: #bba8e0; font-size: 11.5px; }

    .dvs-titulo { display: flex; align-items: center; gap: 10px; margin: 0 2px 14px; color: #fff; font-weight: 900; font-size: 20px; }
    .dvs-titulo::after { content: ""; flex: 1; height: 1px; background: linear-gradient(90deg, rgba(192, 132, 252, .6), transparent); }

    .dvs-grade { display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 16px; }
    .dvs-card { position: relative; display: flex; flex-direction: column; border-radius: 20px; padding: 22px 16px 16px; text-align: center;
        background: linear-gradient(180deg, rgba(34, 15, 60, .95), rgba(14, 6, 26, .95));
        border: 1px solid rgba(192, 132, 252, .35); transition: transform .2s, box-shadow .2s, border-color .2s; }
    .dvs-card:hover { transform: translateY(-4px); border-color: rgba(232, 121, 249, .9); box-shadow: 0 10px 34px rgba(168, 85, 247, .45); }
    .dvs-card.top { border: 2px solid #e879f9; box-shadow: 0 0 30px rgba(232, 121, 249, .5);
        background: linear-gradient(180deg, rgba(76, 29, 149, .9), rgba(20, 8, 38, .96)); }
    .dvs-card.top::before { content: ""; position: absolute; inset: -2px; border-radius: 20px; pointer-events: none;
        background: linear-gradient(120deg, transparent 30%, rgba(255, 255, 255, .12) 50%, transparent 70%); background-size: 250% 100%;
        animation: dvsBrilho 3.5s linear infinite; }
    @keyframes dvsBrilho { from { background-position: 150% 0; } to { background-position: -100% 0; } }
    .dvs-selo { position: absolute; top: -12px; left: 50%; transform: translateX(-50%); white-space: nowrap;
        font-size: 10.5px; font-weight: 900; letter-spacing: 1.5px; padding: 5px 12px; border-radius: 99px; color: #fff; }
    .dvs-selo.v { background: linear-gradient(90deg, #a855f7, #e879f9); box-shadow: 0 0 16px rgba(232, 121, 249, .7); }
    .dvs-selo.m { background: linear-gradient(90deg, #f59e0b, #facc15); color: #3b1a00; box-shadow: 0 0 16px rgba(250, 204, 21, .6); }
    .dvs-card .dvs-moeda { width: 56px; height: 56px; font-size: 26px; margin: 4px auto 10px; }
    .dvs-qtd { font-size: 30px; font-weight: 900; color: #fff; line-height: 1; }
    .dvs-un { font-size: 12px; letter-spacing: 2px; color: #c4b5fd; font-weight: 800; text-transform: uppercase; margin-top: 4px; }
    .dvs-bonus { display: inline-block; margin: 10px auto 0; padding: 4px 10px; border-radius: 99px; font-size: 12px; font-weight: 800;
        color: #4ade80; background: rgba(74, 222, 128, .12); border: 1px solid rgba(74, 222, 128, .45); }
    .dvs-sem { margin: 10px auto 0; font-size: 12px; color: #8f7bb5; min-height: 26px; line-height: 26px; }
    .dvs-linha { height: 1px; margin: 16px 0 12px; background: linear-gradient(90deg, transparent, rgba(192, 132, 252, .45), transparent); }
    .dvs-preco { font-size: 28px; font-weight: 900; color: #fff; }
    .dvs-por { font-size: 11.5px; color: #a993cf; margin: 2px 0 14px; }
    .dvs-comprar { margin-top: auto; display: block; padding: 13px 10px; border-radius: 14px; font-weight: 900; letter-spacing: .5px;
        color: #fff !important; text-decoration: none !important; background: linear-gradient(90deg, #7c3aed, #c026d3);
        box-shadow: 0 6px 20px rgba(192, 38, 211, .45); transition: filter .2s, transform .2s; }
    .dvs-comprar:hover { filter: brightness(1.15); transform: scale(1.02); }
    .dvs-card.top .dvs-comprar { background: linear-gradient(90deg, #e879f9, #a855f7); }
    .dvs-comprar.disabled { opacity: .45; pointer-events: none; }

    .dvs-confia { display: flex; flex-wrap: wrap; justify-content: center; gap: 8px 18px; margin-top: 22px; padding: 14px;
        border-radius: 16px; background: rgba(7, 3, 15, .55); border: 1px solid rgba(192, 132, 252, .22); color: #cbb8ee; font-size: 13px; }
    .dvs-confia b { color: #fff; }
    .dvs-vazio { padding: 26px; border-radius: 18px; text-align: center; color: #fecaca; background: rgba(127, 29, 29, .35); border: 1px solid rgba(248, 113, 113, .5); }

    @media (max-width: 991px) { .dvs-grade { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 18px 12px; } }
    @media (max-width: 576px) {
        .dvs-hero { padding: 22px 16px 18px; }
        .dvs-hero h1 { font-size: 25px; }
        .dvs-hero p { font-size: 14px; }
        .dvs-card { padding: 20px 10px 12px; }
        .dvs-qtd { font-size: 24px; }
        .dvs-preco { font-size: 22px; }
        .dvs-card .dvs-moeda { width: 46px; height: 46px; font-size: 21px; }
        .dvs-selo { font-size: 9px; padding: 4px 9px; letter-spacing: 1px; }
        .dvs-comprar { padding: 11px 6px; font-size: 13px; }
        .dvs-passo span { display: none; }
    }

    /* ===== OFERTAS (pacote com nome começando com "Oferta") ===== */
    .dvo-tit{display:flex;align-items:center;gap:8px;margin:2px 2px 12px;font-weight:900;font-size:1rem}
    .dvo-tit svg{width:20px;height:20px;color:#fb923c;filter:drop-shadow(0 0 6px rgba(251,146,60,.7))}
    .dvo-tit span{margin-left:auto;font-size:.66rem;font-weight:800;padding:4px 9px;border-radius:999px;background:rgba(239,68,68,.18);border:1px solid rgba(248,113,113,.45);color:#fecaca}
    .dvo{position:relative;margin:22px 0 12px;padding:1.6px;border-radius:16px;isolation:isolate}
    .dvo:before{content:"";position:absolute;inset:0;border-radius:16px;z-index:-1;background:conic-gradient(from var(--a,0deg),#f97316,#ef4444,#a855f7,#e879f9,#facc15,#f97316);animation:gira 3s linear infinite}
    @property --a{syntax:'<angle>';inherits:false;initial-value:0deg}
    @keyframes gira{to{--a:360deg}}
    .dvo-fogo{position:absolute;left:10%;right:10%;top:-11px;height:22px;z-index:-2;pointer-events:none}
    .dvo-fogo i{position:absolute;bottom:0;width:20px;height:22px;border-radius:50% 50% 45% 45%/60% 60% 40% 40%;background:radial-gradient(ellipse at 50% 85%,#fff7c2 0%,#fde047 18%,#fb923c 45%,rgba(239,68,68,.7) 70%,transparent 75%);filter:blur(3px);transform-origin:50% 100%;animation:chama 1.1s ease-in-out infinite alternate;opacity:.95}
    @keyframes chama{0%{transform:scaleY(.8) translateY(4px) rotate(-3deg)}100%{transform:scaleY(1.15) translateY(-2px) rotate(3deg)}}
    .dvo-in{position:relative;overflow:hidden;border-radius:15px;padding:10px 11px;display:flex;align-items:center;gap:10px;background:radial-gradient(130% 90% at 50% 120%,rgba(249,115,22,.35),transparent 60%),linear-gradient(160deg,rgba(40,10,30,.96),rgba(14,6,28,.96))}
    .dvo-faisca{position:absolute;bottom:-6px;width:4px;height:4px;border-radius:50%;background:#fde047;box-shadow:0 0 6px #fb923c;animation:sobe 2.4s linear infinite;opacity:0}
    @keyframes sobe{0%{transform:translateY(0);opacity:0}15%{opacity:1}100%{transform:translateY(-150px) translateX(10px);opacity:0}}
    .dvo-topo{display:flex;align-items:center;justify-content:space-between;gap:8px}
    .dvo-selo{display:inline-flex;align-items:center;gap:5px;font-size:.66rem;font-weight:900;letter-spacing:.6px;padding:5px 10px;border-radius:999px;background:linear-gradient(135deg,#f97316,#ef4444);box-shadow:0 4px 14px rgba(239,68,68,.5)}
    .dvo-selo svg{width:12px;height:12px}
    .dvo-desc{font-size:.7rem;font-weight:900;padding:5px 9px;border-radius:9px;color:#1a0b00;background:linear-gradient(135deg,#fde047,#fb923c)}
    .dvo-meio{display:flex;align-items:center;gap:12px;margin-top:12px}
    .dvo-moeda{flex:none;width:42px;height:42px;border-radius:13px;display:grid;place-items:center;background:linear-gradient(135deg,#7c3aed,#c026d3);box-shadow:0 0 0 3px rgba(251,146,60,.35),0 8px 22px rgba(239,68,68,.35)}
    .dvo-moeda svg{width:22px;height:22px}
    .dvo-qtd b{display:block;font-size:2rem;font-weight:900;line-height:1;letter-spacing:-.5px;background:linear-gradient(90deg,#fff,#fde68a);-webkit-background-clip:text;color:transparent}
    .dvo-qtd small{font-size:.7rem;font-weight:800;letter-spacing:.6px;color:#fdba74}
    .dvo-qtd p{margin:3px 0 0;font-size:.72rem;color:#d8c7f5}
    .dvo-baixo{display:flex;align-items:center;gap:10px;margin-top:13px;padding-top:12px;border-top:1px dashed rgba(251,146,60,.35)}
    .dvo-preco{flex:1}
    .dvo-preco s{font-size:.74rem;color:#a593c7}
    .dvo-preco strong{display:block;font-size:1.45rem;font-weight:900;line-height:1.05}
    .dvo-preco em{font-style:normal;font-size:.64rem;color:#86efac;font-weight:800}
    .dvo-bt{flex:none;display:flex;align-items:center;gap:7px;height:44px;padding:0 16px;border:0;border-radius:13px;font:inherit;font-size:.9rem;font-weight:900;color:#fff;background:linear-gradient(135deg,#f97316,#ef4444 55%,#c026d3);box-shadow:0 8px 20px rgba(239,68,68,.45);animation:pulsa 1.6s ease-in-out infinite}
    @keyframes pulsa{50%{box-shadow:0 8px 28px rgba(249,115,22,.75)}}
    .dvo-bt svg{width:16px;height:16px}
    .dvo-tempo{display:flex;align-items:center;gap:6px;margin-top:10px;font-size:.68rem;color:#fdba74;font-weight:700}
    .dvo-tempo svg{width:13px;height:13px}
    .dvo-info{flex:1;min-width:0}
    .dvo-l1{display:flex;align-items:center;gap:6px}
    .dvo-l1 b{font-size:1.25rem;font-weight:900;line-height:1;background:linear-gradient(90deg,#fff,#fde68a);-webkit-background-clip:text;color:transparent}
    .dvo-l1 small{font-size:.58rem;font-weight:800;color:#fdba74;letter-spacing:.4px}
    .dvo-pill{font-size:.56rem;font-weight:900;padding:2px 6px;border-radius:6px;color:#1a0b00;background:linear-gradient(135deg,#fde047,#fb923c)}
    .dvo-l2{margin-top:4px;font-size:.72rem;color:#d8c7f5;white-space:nowrap}
    .dvo-l2 s{color:#8e7bb5;margin-right:4px}
    .dvo-l2 strong{font-size:.95rem;color:#fff;font-weight:900}
    .dvo-l3{margin-top:2px;font-size:.6rem;color:#86efac;font-weight:800}
    .dvo-bt{height:38px!important;padding:0 13px!important;font-size:.82rem!important;border-radius:11px!important}
    .dvo-tit { display: flex; align-items: center; gap: 8px; margin: 0 2px 4px; font-weight: 900; font-size: 20px; color: #fff; }
    .dvo-grade { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 0 14px; margin-bottom: 18px; }
    .dvo-nome { font-size: .6rem; font-weight: 900; letter-spacing: .6px; text-transform: uppercase; color: #fdba74; margin-bottom: 2px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvo-bt { text-decoration: none !important; }
    .dvo-in .dvo-tempo { margin: 3px 0 0; font-size: .64rem; color: #fdba74; font-weight: 700; display: flex; align-items: center; gap: 4px; }
    .dvo-in .dvo-tempo b { font-variant-numeric: tabular-nums; color: #fff; background: rgba(239, 68, 68, .25); border: 1px solid rgba(248, 113, 113, .45); padding: 0 5px; border-radius: 5px; }
    .dvo-bt.disabled { opacity: .45; pointer-events: none; }

    /* ===== PACOTES EM NÍVEIS (cupom) ===== */
    .dvn-tit { color: #fff; font-weight: 900; font-size: 20px; margin: 4px 2px 0; }
    .dvn-sub { color: #b9a6dd; font-size: 13px; margin: 0 2px 12px; }
    .dvn-lista { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 14px; }
    .dvn { position: relative; display: flex; }
    .dvn-e { flex: 1; min-width: 0; display: flex; align-items: center; gap: 11px; padding: 12px; border-radius: 16px 0 0 16px;
        background: linear-gradient(135deg, color-mix(in srgb, var(--c) 22%, transparent), rgba(20, 7, 36, .35));
        backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); border: 1px solid color-mix(in srgb, var(--c) 55%, transparent); border-right: 0; }
    .dvn-md { flex: none; width: 44px; height: 44px; display: grid; place-items: center; clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%);
        background: linear-gradient(135deg, var(--c), var(--c2)); }
    .dvn-md svg { width: 19px; height: 19px; }
    .dvn-tx { min-width: 0; }
    .dvn-tx small { font-size: 10px; font-weight: 900; letter-spacing: 1px; color: var(--c2); }
    .dvn-tx b { display: block; font-size: 24px; font-weight: 900; line-height: 1.05; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvn-tx p { margin: 2px 0 0; font-size: 11.5px; color: #c4b5fd; }
    .dvn-tx p i { font-style: normal; color: #86efac; font-weight: 800; }
    .dvn-tx p.dvn-mil { margin-top: 4px; font-size: 11px; color: #e9d5ff; font-weight: 700; }
    .dvn-tx p.dvn-mil em { font-style: normal; margin-left: 4px; font-size: 9.5px; font-weight: 900; padding: 1px 6px; border-radius: 6px;
        color: #052e16; background: linear-gradient(90deg, #4ade80, #a3e635); }
    .dvn-d { position: relative; flex: none; width: 104px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 5px;
        border-radius: 0 16px 16px 0; text-decoration: none !important; color: #fff !important;
        background: linear-gradient(160deg, color-mix(in srgb, var(--c) 70%, transparent), color-mix(in srgb, var(--c2) 55%, transparent));
        backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); border: 1px solid color-mix(in srgb, var(--c2) 60%, transparent); border-left: 2px dashed rgba(255, 255, 255, .4);
        transition: filter .2s; }
    .dvn-d:hover { filter: brightness(1.15); }
    .dvn-d b { font-size: 17px; font-weight: 900; text-shadow: 0 1px 2px rgba(0, 0, 0, .35); }
    .dvn-d span { font-size: 9.5px; font-weight: 900; letter-spacing: .6px; padding: 4px 9px; border-radius: 7px; background: rgba(0, 0, 0, .28); }
    .dvn-d.disabled { opacity: .45; pointer-events: none; }
    .dvn-inf { display: flex; align-items: center; gap: 8px; margin-top: 12px; padding: 11px 12px; border-radius: 14px; font-size: 12.5px; font-weight: 700; color: #bbf7d0;
        background: rgba(74, 222, 128, .06); backdrop-filter: blur(6px); border: 1px solid rgba(74, 222, 128, .35); }
    .dvn-inf svg { flex: none; width: 18px; height: 18px; color: #4ade80; }

    /* ===== LOJA NO ESTILO DA ARTE DVCL ===== */
    .dva-met { font-style: italic; font-weight: 900; background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%);
        -webkit-background-clip: text; background-clip: text; color: transparent; filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)) drop-shadow(0 0 10px rgba(192, 132, 252, .45)); }
    .dva-ofh { display: flex; align-items: center; justify-content: space-between; margin: 0 2px 18px; }
    .dva-ofh > b { display: flex; align-items: center; gap: 6px; font-size: 26px; }
    .dva-ofh > b svg { width: 26px; height: 26px; color: #fb923c; filter: drop-shadow(0 0 8px #f97316); }
    .dva-ofh > span { font-style: italic; font-weight: 800; font-size: 12px; padding: 5px 11px; border-radius: 999px; color: #fff; background: rgba(14, 6, 28, .7); border: 1px solid rgba(192, 132, 252, .5); }
    .dva-ofh > span i { font-style: italic; color: #f87171; }
    .dva-of { margin: 0 0 22px !important; }
    .dva-of-in { position: relative; overflow: hidden; display: flex; align-items: center; gap: 10px; padding: 9px 11px; border-radius: 15px;
        background: linear-gradient(160deg, rgba(40, 10, 60, .75), rgba(14, 6, 28, .8)); backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); }
    .dva-cofre { width: 62px; flex: none; filter: drop-shadow(0 0 10px rgba(168, 85, 247, .6)); }
    .dva-of-tx { flex: 1; min-width: 0; }
    .dva-of-nome { font-style: italic; font-weight: 900; font-size: 10px; letter-spacing: .8px; text-transform: uppercase; color: #fdba74; }
    .dva-of-l1 { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
    .dva-of-l1 b { font-size: 26px; line-height: 1; }
    .dva-of-l1 small { font-style: italic; font-weight: 900; font-size: 10.5px; color: #c084fc; }
    .dva-pill { font-style: italic; font-weight: 900; font-size: 11px; padding: 2px 7px; border-radius: 6px; color: #1a0b00; background: linear-gradient(135deg, #fde047, #f59e0b); box-shadow: 0 0 10px rgba(250, 204, 21, .5); }
    .dva-of-l2 { display: flex; align-items: baseline; gap: 7px; margin-top: 2px; }
    .dva-of-l2 s { font-style: italic; font-weight: 800; font-size: 12px; color: #9f8cc8; text-decoration-color: #ef4444; text-decoration-thickness: 2px; }
    .dva-of-l2 b { font-size: 23px; }
    .dva-of-l3 { display: flex; align-items: center; gap: 6px; margin-top: 3px; font-size: 11px; font-style: italic; font-weight: 800; }
    .dva-of-l3 em { font-style: italic; color: #4ade80; }
    .dva-of-l3 .dvo-tempo { margin: 0; display: inline; }
    .dva-of-l3 .dvo-tempo b { font-style: normal; font-variant-numeric: tabular-nums; color: #fff; padding: 0 6px; border-radius: 5px; background: rgba(239, 68, 68, .3); border: 1px solid rgba(248, 113, 113, .5); }
    .dva-of-bt { flex: none; display: flex; align-items: center; gap: 5px; height: 44px; padding: 0 14px; border-radius: 13px; font-style: italic; font-weight: 900; font-size: 16px;
        color: #fff !important; text-decoration: none !important; background: linear-gradient(180deg, #f43f5e, #be123c);
        box-shadow: 0 0 0 2px rgba(232, 121, 249, .6), 0 6px 18px rgba(244, 63, 94, .5); animation: pulsa 1.6s ease-in-out infinite; }
    .dva-of-bt svg { width: 17px; height: 17px; }
    .dva-of-bt.disabled, .dva-nv-d a.disabled { opacity: .45; pointer-events: none; }
    .dva-nvh { text-align: center; margin: 0 0 12px; }
    .dva-nvh b { display: block; font-size: 30px; line-height: 1.05; }
    .dva-nvh p { margin: 4px 0 0; font-style: italic; font-weight: 800; font-size: 12.5px; color: #e9d5ff; }
    .dva-nvh p span { color: #c084fc; }
    .dva-lista { display: grid; grid-template-columns: repeat(auto-fill, minmax(340px, 1fr)); gap: 12px 14px; }
    .dva-nv { position: relative; display: flex; align-items: stretch; border-radius: 16px;
        background: linear-gradient(100deg, color-mix(in srgb, var(--c) 28%, transparent), rgba(14, 6, 28, .45) 55%, color-mix(in srgb, var(--c) 18%, transparent));
        backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); border: 1.5px solid color-mix(in srgb, var(--c2) 70%, transparent);
        box-shadow: 0 0 18px color-mix(in srgb, var(--c) 35%, transparent); }
    .dva-nv-e { flex: 1; min-width: 0; display: flex; align-items: center; gap: 9px; padding: 8px 6px 8px 8px; }
    .dva-nv-e img, .dva-hex { width: 70px; height: auto; flex: none; filter: drop-shadow(0 0 8px color-mix(in srgb, var(--c2) 70%, transparent)); }
    .dva-hex { height: 80px; display: grid; place-items: center; clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%); background: linear-gradient(135deg, var(--c), var(--c2)); }
    .dva-hex svg { width: 28px; height: 28px; }
    .dva-nv-tx { min-width: 0; }
    .dva-nv-tx small { display: block; font-style: italic; font-weight: 900; font-size: 13px; letter-spacing: .5px; color: var(--c2); text-shadow: 0 0 8px color-mix(in srgb, var(--c) 70%, transparent); }
    .dva-q { display: flex; align-items: center; gap: 6px; }
    .dva-q b { font-size: 28px; line-height: 1; white-space: nowrap; }
    .dva-un { display: block; font-style: italic; font-weight: 900; font-size: 12px; color: #fbbf24; }
    .dva-un i { font-style: normal; color: #4ade80; font-size: 11px; margin-left: 5px; }
    .dva-mil { display: inline-block; margin-top: 4px; font-style: italic; font-weight: 800; font-size: 11px; color: #fff; padding: 2px 8px; border-radius: 7px; background: rgba(0, 0, 0, .45); border: 1px solid rgba(255, 255, 255, .12); }
    .dva-bar { display: inline-flex; align-items: center; gap: 2px; font-style: italic; font-weight: 900; font-size: 9.5px; line-height: 1; padding: 3px 5px; border-radius: 7px;
        color: #4ade80; background: rgba(22, 101, 52, .35); border: 1px solid #22c55e; box-shadow: 0 0 10px rgba(34, 197, 94, .45); }
    .dva-bar svg { width: 12px; height: 12px; }
    .dva-nv-d { flex: none; width: 116px; display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 6px; padding: 8px;
        border-left: 1px solid color-mix(in srgb, var(--c2) 40%, transparent); }
    .dva-nv-d b { font-size: 19px; white-space: nowrap; }
    .dva-nv-d a { display: flex; align-items: center; gap: 5px; padding: 7px 10px; border-radius: 10px; font-style: italic; font-weight: 900; font-size: 12px;
        color: #fff !important; text-decoration: none !important; background: linear-gradient(180deg, #9333ea, #6b21a8);
        box-shadow: 0 0 0 1.5px rgba(232, 121, 249, .7), 0 0 12px rgba(168, 85, 247, .5); }
    .dva-nv-d a svg { width: 14px; height: 14px; }
    .dva-rod { display: flex; justify-content: space-around; flex-wrap: wrap; gap: 6px; margin-top: 14px; padding: 10px 8px; border-radius: 13px;
        background: rgba(14, 6, 28, .7); border: 1px solid rgba(192, 132, 252, .35); font-style: italic; font-weight: 800; font-size: 11px; color: #fff; }
    .dva-rod span { display: flex; align-items: center; gap: 5px; }
    .dva-rod svg { width: 15px; height: 15px; }

    /* ===== RESGATAR CÓDIGO ===== */
    .dvr { display: flex; margin: 2px 0 20px; border-radius: 14px; overflow: hidden; cursor: pointer; text-decoration: none !important; color: #fff !important;
        border: 1.5px solid rgba(74, 222, 128, .55); box-shadow: 0 0 14px rgba(74, 222, 128, .2); transition: filter .2s; }
    .dvr:hover { filter: brightness(1.12); }
    .dvr-e { flex: 1; min-width: 0; display: flex; align-items: center; gap: 10px; padding: 8px 11px;
        background: linear-gradient(110deg, rgba(22, 163, 74, .3), rgba(14, 6, 28, .55)); backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); }
    .dvr-ic { flex: none; width: 38px; height: 38px; border-radius: 11px; display: grid; place-items: center; color: #052e16;
        background: linear-gradient(135deg, #4ade80, #a3e635); box-shadow: 0 0 12px rgba(74, 222, 128, .5); }
    .dvr-ic svg { width: 20px; height: 20px; }
    .dvr-tx { min-width: 0; line-height: 1.15; }
    .dvr-tx b { display: block; font-style: italic; font-weight: 900; font-size: 15px; }
    .dvr-tx small { display: block; font-style: italic; font-size: 11px; color: #bbf7d0; }
    .dvr-d { flex: none; width: 96px; display: grid; place-items: center; font-style: italic; font-weight: 900; font-size: 13px; letter-spacing: .5px;
        background: linear-gradient(160deg, #16a34a, #65a30d); border-left: 2px dashed rgba(255, 255, 255, .5); }
</style>

<section class="content">
    <div class="container-fluid dvs">

        {{-- RESGATAR CÓDIGO --}}
        <a class="dvr" data-toggle="modal" data-target="#redeemVoucherModal" role="button">
            <span class="dvr-e"><span class="dvr-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="8" width="18" height="4" rx="1"/><path d="M12 8v13M19 12v9H5v-9M7.5 8a2.5 2.5 0 0 1 0-5C10 3 12 8 12 8s2-5 4.5-5a2.5 2.5 0 0 1 0 5"/></svg></span><span class="dvr-tx"><b>Ganhou um código?</b><small>Resgate e as {{ $credits_display_name }} caem na hora</small></span></span>
            <span class="dvr-d">RESGATAR</span>
        </a>

        @if ($isStoreEnabled && $shopProducts->count() > 0)
            @php
                $todos = $shopProducts->values();
                $ehOferta = fn ($p) => strtolower($p->type) == 'credits' && \Illuminate\Support\Str::startsWith(mb_strtolower(trim($p->display)), 'oferta');
                // só 1 oferta por vez: vale a última que você ligou/editou, e ela dura 24 horas
                $ofertas = $todos->filter($ehOferta)->sortByDesc(fn ($p) => optional($p->updated_at)->timestamp ?? 0)->values();
                $ofertaAtiva = $ofertas->first();
                foreach ($ofertas as $o) {
                    $venceu = $o->updated_at && $o->updated_at->copy()->addDay()->isPast();
                    if ($o !== $ofertaAtiva || $venceu) {
                        \App\Models\ShopProduct::whereKey($o->id)->update(['disabled' => true]);
                        if ($o === $ofertaAtiva) $ofertaAtiva = null;
                    }
                }
                $ofertas = $ofertaAtiva ? collect([$ofertaAtiva]) : collect();
                $ofertaFim = $ofertaAtiva ? $ofertaAtiva->updated_at->copy()->addDay() : null;
                $lista = $todos->reject($ehOferta)->values();
                $creditos = $lista->filter(fn ($p) => strtolower($p->type) == 'credits');
                // preço "cheio" = o pacote normal mais caro por moeda
                $taxaCheia = $creditos->filter(fn ($p) => $p->quantity > 0)->map(fn ($p) => $p->price / $p->quantity)->max() ?: 0;
                $planoMin = \App\Models\Product::where('disabled', false)->where('price', '>', 0)->min('price');
                $idMelhor = optional($creditos->sortByDesc('quantity')->first())->id;
                $idVendido = $creditos->count() >= 3 ? optional($creditos->sortBy('price')->values()->get($creditos->count() - 2))->id : null;
            @endphp

            @if ($ofertas->count())
                @php
                    $o = $ofertas->first();
                    $cheio = $taxaCheia ? $o->quantity * $taxaCheia : 0;
                    $desc = $cheio > $o->price ? round(100 * (1 - $o->price / $cheio)) : 0;
                    $meses = $planoMin ? floor($o->quantity / $planoMin) : 0;
                    $nomeOf = trim(preg_replace('/^oferta\s*[:\-–]?\s*/iu', '', $o->display));
                @endphp
                <div class="dva-ofh"><b><svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2c1 3.5-1.5 5-1.5 7.5 0 1.4 1 2.5 2.3 2.5 1.6 0 2.4-1.4 2.2-3.2C17.6 10.6 19 13 19 15.5 19 19.1 15.9 22 12 22s-7-2.9-7-6.5C5 10.5 10.5 8 12 2z"/></svg><span class="dva-met">Ofertas</span></b><span>por tempo <i>limitado</i></span></div>
                <div class="dva-of dvo">
                    <div class="dvo-fogo"><i style="left:6%;animation-delay:.1s"></i><i style="left:22%;height:26px;animation-delay:.5s"></i><i style="left:40%;animation-delay:.2s"></i><i style="left:58%;height:28px;animation-delay:.7s"></i><i style="left:76%;animation-delay:.3s"></i><i style="left:92%;height:25px;animation-delay:.6s"></i></div>
                    <div class="dva-of-in">
                        <span class="dvo-faisca" style="left:20%"></span><span class="dvo-faisca" style="left:55%;animation-delay:.8s"></span><span class="dvo-faisca" style="left:80%;animation-delay:1.4s"></span>
                        <img class="dva-cofre" src="/img/arte/dvcl-cofre.webp" alt="" onerror="this.style.visibility='hidden'">
                        <div class="dva-of-tx">
                            @if ($nomeOf !== '')<div class="dva-of-nome">{{ $nomeOf }}</div>@endif
                            <div class="dva-of-l1"><b class="dva-met">{{ Currency::formatForDisplay($o->quantity, 0) }}</b><small>{{ mb_strtoupper($credits_display_name) }}</small>@if ($desc > 0)<span class="dva-pill">-{{ $desc }}%</span>@endif</div>
                            <div class="dva-of-l2">@if ($desc > 0)<s>{{ Currency::formatToCurrency($cheio, $o->currency_code) }}</s>@endif<b class="dva-met">{{ Currency::formatToCurrency($o->price, $o->currency_code) }}</b></div>
                            <div class="dva-of-l3">@if ($desc > 0)<em>economize {{ Currency::formatToCurrency($cheio - $o->price, $o->currency_code) }}</em>@elseif ($meses >= 1)<em>{{ $meses }} {{ $meses == 1 ? 'mês' : 'meses' }} de bot</em>@endif
                                <span class="dvo-tempo" data-fim="{{ $ofertaFim ? $ofertaFim->timestamp : 0 }}"><b>--:--:--</b></span></div>
                        </div>
                        <a href="{{ route('checkout', $o->id) }}" class="dva-of-bt @cannot('user.shop.buy') disabled @endcannot"><svg viewBox="0 0 24 24" fill="currentColor"><path d="M13 2 4 14h7l-1 8 9-12h-7z"/></svg>Quero</a>
                    </div>
                </div>
            @endif

            @if ($lista->count())
            @php
                // níveis pela ordem de preço: o mais barato é Bronze, o mais caro é Diamante
                $niveis = [['BRONZE', '#c2410c', '#fb923c', 'bronze'], ['PRATA', '#64748b', '#e2e8f0', 'prata'], ['OURO', '#ca8a04', '#fde047', 'ouro'],
                           ['DIAMANTE', '#9333ea', '#e879f9', 'diamante'], ['RUBI', '#be123c', '#fb7185', ''], ['ESMERALDA', '#047857', '#34d399', '']];
                $ordenados = $lista->sortBy('price')->values();
            @endphp
            <div class="dva-nvh"><b class="dva-met">Escolha seu Nível!</b><p>Quanto maior o nível, mais <span>{{ $credits_display_name }}</span> de bônus!</p></div>
            <div class="dva-lista">
                @foreach ($ordenados as $i => $p)
                    @php
                        $ehMoeda = strtolower($p->type) == 'credits';
                        $bonus = null;
                        if (preg_match('/\+\s*([\d\.]+)\s*de\s*b[oô]nus/iu', $p->display, $m)) { $bonus = $m[1]; }
                        $nv = $niveis[min($i, count($niveis) - 1)];
                        if ($i == $ordenados->count() - 1 && $ordenados->count() <= 4) $nv = $niveis[3];
                        $porMil = ($ehMoeda && $p->quantity > 0) ? ($p->price / $p->quantity) * 1000 : null;
                        $maisBarato = ($porMil && $taxaCheia) ? round(100 * (1 - ($p->price / $p->quantity) / $taxaCheia)) : 0;
                    @endphp
                    <div class="dva-nv" style="--c:{{ $nv[1] }};--c2:{{ $nv[2] }}">
                        <div class="dva-nv-e">
                            @if ($nv[3])
                                <img src="/img/arte/dvcl-{{ $nv[3] }}.webp" alt="" onerror="this.style.visibility='hidden'">
                            @else
                                <div class="dva-hex"><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2.2"><ellipse cx="12" cy="7" rx="6" ry="2.6"/><path d="M6 7v10c0 1.4 2.7 2.6 6 2.6s6-1.2 6-2.6V7M6 12c0 1.4 2.7 2.6 6 2.6s6-1.2 6-2.6"/></svg></div>
                            @endif
                            <div class="dva-nv-tx">
                                <small>{{ $nv[0] }}</small>
                                @if ($ehMoeda)
                                    <div class="dva-q"><b class="dva-met">{{ Currency::formatForDisplay($p->quantity, 0) }}</b>@if ($maisBarato > 0)<span class="dva-bar">{{ $maisBarato }}% mais<br>barato<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><path d="M6 15l6-6 6 6"/><path d="M6 20l6-6 6 6" opacity=".6"/></svg></span>@endif</div>
                                    <span class="dva-un">{{ $credits_display_name }}@if ($bonus)<i>+{{ $bonus }} bônus</i>@endif</span>
                                    @if ($porMil)<span class="dva-mil">R$ {{ number_format($porMil, 2, ',', '.') }} a cada mil</span>@endif
                                @else
                                    <div class="dva-q"><b class="dva-met" style="font-size:1.1rem">{{ $p->display }}</b></div>
                                    <span class="dva-un">{{ $p->type }}</span>
                                @endif
                            </div>
                        </div>
                        <div class="dva-nv-d">
                            <b class="dva-met">{{ Currency::formatToCurrency($p->price, $p->currency_code) }}</b>
                            <a href="{{ route('checkout', $p->id) }}" class="@cannot('user.shop.buy') disabled @endcannot"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="20" r="1.4"/><circle cx="18" cy="20" r="1.4"/><path d="M2 3h3l2.6 12.4a2 2 0 0 0 2 1.6h8.6a2 2 0 0 0 2-1.5L22 8H6"/></svg>COMPRAR</a>
                        </div>
                    </div>
                @endforeach
            </div>
            @endif

            <div class="dva-rod"><span><svg viewBox="0 0 24 24" fill="none" stroke="#4ade80" stroke-width="2.2"><path d="M12 2l8 4v6c0 5-3.5 9-8 10-4.5-1-8-5-8-10V6z"/><path d="M8.5 12l2.5 2.5 4.5-5"/></svg>Compra segura</span><span><svg viewBox="0 0 24 24" fill="#facc15"><path d="M13 2 4 14h7l-1 8 9-12h-7z"/></svg>{{ $credits_display_name }} na hora</span><span><svg viewBox="0 0 24 24" fill="none" stroke="#c084fc" stroke-width="2.2"><path d="M4 14v-2a8 8 0 0 1 16 0v2"/><rect x="2" y="14" width="5" height="6" rx="2"/><rect x="17" y="14" width="5" height="6" rx="2"/></svg>Suporte</span></div>
        @else
            <div class="dvs-vazio">
                <h4 style="margin:0">
                    @if ($shopProducts->count() == 0)
                        Nenhum pacote à venda no momento.
                    @else
                        A loja ainda não está configurada.
                    @endif
                </h4>
            </div>
        @endif

    </div>
</section>

<script>
    (function () {
        const els = document.querySelectorAll('.dvo-tempo[data-fim]');
        if (!els.length) return;
        const z = n => String(n).padStart(2, '0');
        function tique() {
            els.forEach(el => {
                const r = Math.max(0, +el.dataset.fim - Math.floor(Date.now() / 1000));
                el.querySelector('b').textContent = z(Math.floor(r / 3600)) + ':' + z(Math.floor(r % 3600 / 60)) + ':' + z(r % 60);
                if (r <= 0) { const c = el.closest('.dvo'); if (c) c.style.display = 'none'; }
            });
        }
        tique(); setInterval(tique, 1000);
    })();
    const getUrlParameter = (param) => new URLSearchParams(window.location.search).get(param);
    const voucherCode = getUrlParameter('voucher');
    if (voucherCode) {
        $(function () {
            $('#redeemVoucherModal').modal('show');
            $('#redeemVoucherCode').val(voucherCode);
        });
    }
</script>
@endsection
FIMDVCL
mkdir -p "$(dirname "$L/themes/DVCL/views/servers/index.blade.php")"
cat > "$L/themes/DVCL/views/servers/index.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
<style>
    .dvsv { position: relative; z-index: 2; padding: 10px 4px 30px; }
    .dvsv-topo { display: flex; flex-wrap: wrap; align-items: center; justify-content: space-between; gap: 12px; margin-bottom: 18px; }
    .dvsv-topo h1 { margin: 0; font-size: 26px; font-weight: 900; color: #fff; text-shadow: 0 0 18px rgba(232, 121, 249, .6); border: 0 !important; padding: 0 !important; }
    .dvsv-topo small { display: block; color: #c4b5fd; font-size: 13px; font-weight: 600; margin-top: 2px; }
    .dvsv-acoes { display: flex; gap: 8px; flex-wrap: wrap; }
    .dvsv-criar { display: inline-flex; align-items: center; gap: 8px; padding: 11px 18px; border-radius: 14px; font-weight: 900;
        color: #fff !important; text-decoration: none !important; background: linear-gradient(90deg, #7c3aed, #c026d3);
        box-shadow: 0 6px 22px rgba(192, 38, 211, .5); }
    .dvsv-criar.disabled { opacity: .45; pointer-events: none; }
    .dvsv-db { display: inline-flex; align-items: center; gap: 6px; padding: 11px 14px; border-radius: 14px; font-weight: 800;
        color: #e9d5ff !important; text-decoration: none !important; background: rgba(22, 10, 40, .8); border: 1px solid rgba(192, 132, 252, .45); }

    .dvsv-grade { display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 14px; }
    .dvsv-card { position: relative; display: flex; flex-direction: column; border-radius: 18px; overflow: hidden;
        background: linear-gradient(180deg, rgba(30, 12, 54, .88), rgba(10, 4, 20, .9));
        border: 1px solid rgba(192, 132, 252, .38); box-shadow: 0 8px 28px rgba(0, 0, 0, .45); transition: transform .2s, border-color .2s, box-shadow .2s; }
    .dvsv-card:hover { transform: translateY(-3px); border-color: rgba(232, 121, 249, .85); box-shadow: 0 10px 30px rgba(168, 85, 247, .4); }
    .dvsv-card::before { content: ""; position: absolute; left: 0; right: 0; top: 0; height: 3px; background: linear-gradient(90deg, #a855f7, #e879f9, #67e8f9); }
    .dvsv-card.off::before { background: linear-gradient(90deg, #ef4444, #f59e0b); }

    .dvsv-cab { display: flex; align-items: center; gap: 10px; padding: 14px 14px 10px; }
    .dvsv-ico { flex: none; width: 42px; height: 42px; border-radius: 12px; display: grid; place-items: center;
        background: linear-gradient(135deg, rgba(168, 85, 247, .35), rgba(232, 121, 249, .15)); border: 1px solid rgba(232, 121, 249, .45); }
    .dvsv-nome { min-width: 0; flex: 1; }
    .dvsv-nome b { display: block; color: #fff; font-size: 16px; font-weight: 900; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvsv-nome span { display: block; color: #bba8e0; font-size: 12px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvsv-st { flex: none; font-size: 10.5px; font-weight: 900; letter-spacing: .5px; padding: 4px 9px; border-radius: 99px; }
    .dvsv-st.ok { color: #bbf7d0; background: rgba(34, 197, 94, .18); border: 1px solid rgba(74, 222, 128, .55); }
    .dvsv-st.ok::before { content: "● "; color: #4ade80; animation: dvsvPisca 1.6s infinite; }
    .dvsv-st.sus { color: #fecaca; background: rgba(239, 68, 68, .18); border: 1px solid rgba(248, 113, 113, .55); }
    .dvsv-st.can { color: #fde68a; background: rgba(245, 158, 11, .18); border: 1px solid rgba(251, 191, 36, .55); }
    @keyframes dvsvPisca { 50% { opacity: .25; } }

    .dvsv-info { display: grid; grid-template-columns: 1fr 1fr; gap: 6px; padding: 0 14px 12px; }
    .dvsv-i { padding: 8px 10px; border-radius: 12px; background: rgba(7, 3, 15, .55); border: 1px solid rgba(192, 132, 252, .18); min-width: 0; }
    .dvsv-i small { display: block; font-size: 9.5px; letter-spacing: 1px; text-transform: uppercase; color: #a993cf; font-weight: 800; }
    .dvsv-i b { display: block; color: #fff; font-size: 13px; font-weight: 700; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvsv-i b i { color: #c4b5fd; font-size: 11px; margin-left: 3px; cursor: help; }

    .dvsv-bt { display: grid; grid-template-columns: repeat(4, 1fr); gap: 6px; padding: 10px 14px 14px; margin-top: auto; border-top: 1px solid rgba(192, 132, 252, .15); }
    .dvsv-bt a, .dvsv-bt button { display: flex; flex-direction: column; align-items: center; justify-content: center; gap: 2px; padding: 8px 2px;
        border-radius: 12px; font-size: 18px; line-height: 1; border: 1px solid transparent; cursor: pointer; text-decoration: none !important; color: #fff !important; }
    .dvsv-bt span { font-size: 9.5px; font-weight: 800; letter-spacing: .3px; }
    .dvsv-bt .g { background: linear-gradient(135deg, #7c3aed, #a855f7); }
    .dvsv-bt .c { background: rgba(168, 85, 247, .2); border-color: rgba(192, 132, 252, .45); }
    .dvsv-bt .x { background: rgba(245, 158, 11, .16); border-color: rgba(251, 191, 36, .5); }
    .dvsv-bt .d { background: rgba(239, 68, 68, .16); border-color: rgba(248, 113, 113, .5); }
    .dvsv-bt button[disabled] { opacity: .35; cursor: not-allowed; }

    .dvsv-vazio { text-align: center; padding: 40px 20px; border-radius: 20px; background: rgba(22, 10, 40, .75); border: 1px dashed rgba(192, 132, 252, .5); }
    .dvsv-vazio div { font-size: 46px; }
    .dvsv-vazio b { display: block; color: #fff; font-size: 18px; margin: 8px 0 4px; }
    .dvsv-vazio p { color: #c4b5fd; margin: 0 0 16px; }

    /* ícones em vez de emoji */
    .dvsv-topo h1 i { font-size: .8em; margin-right: 6px; background: linear-gradient(135deg, #c084fc, #f0abfc); -webkit-background-clip: text; background-clip: text; color: transparent; }
    .dvsv-criar i, .dvsv-db i { font-size: .9em; }
    .dvsv-ico i { font-size: 18px; color: #f5d0fe; }
    .dvsv-vazio div i { font-size: 40px; color: #c084fc; }
    .dvsv-un { color: #a993cf; font-weight: 600; font-size: .78em; }
    .dvsv-bt i { font-size: 15px; }
    .dvsv-bt .x i { color: #fcd34d; }
    .dvsv-bt .d i { color: #fca5a5; }
    .dvsv-alvo-ico i { font-size: 18px; color: #fff; }

    /* avisos de cancelar/apagar */
    .dvsv-volta { display:flex; align-items:center; gap:10px; margin:10px 0 4px; padding:10px 12px; border-radius:12px; background:rgba(34,197,94,.10); border:1px solid rgba(34,197,94,.35); color:#bbf7d0; font-size:13px; text-align:left; }
    .dvsv-volta i { color:#4ade80; font-size:16px; }
    .dvsv-volta b { color:#fff; }
    .dvsv-volta.nao { background:rgba(148,163,184,.08); border-color:rgba(148,163,184,.3); color:#cbd5e1; }
    .dvsv-volta.nao i { color:#94a3b8; }
    .swal2-popup.dvsv-pop { width: min(420px, 92vw) !important; padding: 22px 18px 20px !important; border-radius: 22px !important; color: #f3e8ff !important;
        background: linear-gradient(180deg, #1e0c36, #0c0518) !important; border: 1px solid rgba(232, 121, 249, .55); box-shadow: 0 0 44px rgba(168, 85, 247, .45) !important; }
    .dvsv-pop .swal2-icon { display: none !important; }
    .dvsv-pop-tit { color: #fff !important; font-size: 21px !important; font-weight: 900 !important; padding: 0 !important; margin: 0 0 12px !important; }
    .dvsv-pop-txt { margin: 0 !important; padding: 0 !important; color: #d8c7f5 !important; font-size: 14.5px !important; line-height: 1.5 !important; }
    .dvsv-pop-txt p { margin: 12px 2px 0; }
    .dvsv-pop-txt b { color: #fff; }
    .dvsv-alvo { display: flex; align-items: center; gap: 12px; text-align: left; padding: 12px 14px; border-radius: 16px;
        background: rgba(7, 3, 15, .7); border: 1px solid rgba(232, 121, 249, .5); box-shadow: inset 0 0 18px rgba(168, 85, 247, .18); }
    .dvsv-alvo-ico { flex: none; width: 42px; height: 42px; border-radius: 12px; display: grid; place-items: center; font-size: 22px;
        background: linear-gradient(135deg, rgba(168, 85, 247, .45), rgba(232, 121, 249, .15)); }
    .dvsv-alvo-txt { min-width: 0; }
    .dvsv-alvo-txt b { display: block; font-size: 17px; font-weight: 900; color: #fff; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }
    .dvsv-alvo-txt span { display: block; font-size: 12.5px; color: #bba8e0; }
    .dvsv-conf { display: block; margin: 14px 0 0; text-align: left; font-size: 13px; font-weight: 700; color: #c4b5fd; }
    .dvsv-conf input { display: block; width: 100%; box-sizing: border-box; margin-top: 6px; padding: 11px 12px; border-radius: 12px; font-size: 15px;
        color: #fff; background: #07030f; border: 1px solid rgba(192, 132, 252, .55); outline: 0; }
    .dvsv-conf input:focus { border-color: #e879f9; box-shadow: 0 0 0 3px rgba(232, 121, 249, .25); }
    .dvsv-pop-bts { display: flex !important; gap: 10px; width: 100%; margin: 18px 0 0 !important; flex-wrap: nowrap !important; }
    .dvsv-pop-bts button { flex: 1; margin: 0 !important; padding: 13px 8px; border-radius: 14px; font-size: 15px; font-weight: 900; cursor: pointer; border: 1px solid transparent; }
    .dvsv-pop-nao { color: #e9d5ff; background: transparent; border-color: rgba(192, 132, 252, .5) !important; }
    .dvsv-pop-sim { color: #fff; background: linear-gradient(90deg, #7c3aed, #c026d3); }
    .dvsv-pop-sim.vermelho { background: linear-gradient(90deg, #dc2626, #e11d48); box-shadow: 0 6px 20px rgba(225, 29, 72, .45); }
    .dvsv-pop-sim.amarelo { color: #3b1a00; background: linear-gradient(90deg, #f59e0b, #facc15); box-shadow: 0 6px 20px rgba(245, 158, 11, .4); }
    .dvsv-pop-sim:disabled { opacity: .35; cursor: not-allowed; box-shadow: none; }

    /* celular: dois por linha, bem compacto */
    @media (max-width: 576px) {
        .dvsv-topo h1 { font-size: 22px; }
        .dvsv-grade { grid-template-columns: repeat(2, minmax(0, 1fr)); gap: 10px; }
        .dvsv-card { border-radius: 14px; }
        .dvsv-cab { flex-wrap: wrap; gap: 6px; padding: 10px 9px 6px; }
        .dvsv-ico { width: 30px; height: 30px; font-size: 16px; border-radius: 9px; }
        .dvsv-nome b { font-size: 13px; }
        .dvsv-nome span { font-size: 10px; }
        .dvsv-nome { flex: 1 1 calc(100% - 40px); }
        .dvsv-st { order: 3; font-size: 9px; padding: 2px 7px; margin-left: 36px; }
        .dvsv-info { grid-template-columns: 1fr; gap: 4px; padding: 0 9px 8px; }
        .dvsv-i { padding: 5px 7px; border-radius: 9px; }
        .dvsv-i small { font-size: 8px; }
        .dvsv-i b { font-size: 11px; }
        .dvsv-bt { grid-template-columns: repeat(4, 1fr); gap: 4px; padding: 7px 8px 9px; }
        .dvsv-bt a, .dvsv-bt button { font-size: 14px; padding: 6px 0; border-radius: 9px; }
        .dvsv-bt span { display: none; }
    }

    /* ===== Modelo 5: cartão com barra de tempo ===== */
    .dvsv-grade { grid-template-columns: repeat(auto-fill, minmax(min(100%, 330px), 1fr)) !important; }
    .dvs5 { padding: 11px !important; border-radius: 16px !important; background: rgba(14, 6, 28, .55) !important; backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px);
        border: 1.5px solid color-mix(in srgb, var(--a) 35%, transparent) !important; }
    .dvs5::before { display: none !important; }
    .dvs5-cab { display: flex; align-items: center; gap: 10px; }
    .dvs5-hx { flex: none; width: 42px; height: 48px; display: grid; place-items: center; color: #fff; font-size: 18px;
        clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%); background: linear-gradient(135deg, var(--a), var(--b)); }
    .dvs5-nome { flex: 1; min-width: 0; }
    .dvs5-nome b { display: block; font-style: italic; font-weight: 900; font-size: 18px; line-height: 1.1; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%); -webkit-background-clip: text; background-clip: text; color: transparent;
        filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)) drop-shadow(0 0 8px rgba(192, 132, 252, .4)); }
    .dvs5-nome span { display: block; font-style: italic; font-size: 11.5px; color: #c4b5fd; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvs5-nome span i { font-size: 10px; opacity: .7; cursor: pointer; }
    .dvs5-preco { flex: none; text-align: right; line-height: 1; }
    .dvs5-preco b { font-style: italic; font-weight: 900; font-size: 17px; background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%);
        -webkit-background-clip: text; background-clip: text; color: transparent; filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)); }
    .dvs5-preco small { display: block; margin-top: 2px; font-style: italic; font-weight: 900; font-size: 8.5px; color: #fbbf24; }
    .dvs5-tempo { margin: 10px 0; }
    .dvs5-barra { height: 6px; border-radius: 9px; background: rgba(0, 0, 0, .45); overflow: hidden; }
    .dvs5-barra div { height: 100%; border-radius: 9px; background: linear-gradient(90deg, #4ade80, #a3e635); }
    .dvs5-tempo.sus .dvs5-barra div { background: linear-gradient(90deg, #f59e0b, #f87171); }
    .dvs5-tempo.can .dvs5-barra div { background: rgba(148, 163, 184, .5); }
    .dvs5-leg { display: flex; justify-content: space-between; gap: 8px; margin-top: 4px; font-style: italic; font-weight: 800; font-size: 10.5px; }
    .dvs5-leg span:first-child { color: #4ade80; }
    .dvs5-tempo.sus .dvs5-leg span:first-child { color: #f87171; }
    .dvs5-tempo.can .dvs5-leg span:first-child { color: #94a3b8; }
    .dvs5-leg span:last-child { color: #c4b5fd; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvs5 .dvsv-bt { display: flex !important; gap: 6px !important; margin: 0 !important; padding: 0 !important; border: 0 !important; }
    .dvs5 .dvsv-bt > * { flex: 1 !important; height: 36px !important; min-width: 0 !important; display: flex !important; align-items: center; justify-content: center; gap: 6px;
        border-radius: 10px !important; font-style: italic; font-weight: 900; font-size: 12px; }
    .dvs5 .dvsv-bt > * { flex-direction: row !important; }
    .dvs5 .dvsv-bt > * span { display: none !important; }
    .dvs5 .dvsv-bt > a.g { flex: 2 !important; background: linear-gradient(180deg, #9333ea, #6b21a8) !important; color: #fff !important; border: 0 !important;
        box-shadow: 0 0 0 1.5px rgba(232, 121, 249, .6), 0 0 12px rgba(168, 85, 247, .4); }
    .dvs5 .dvsv-bt > a.g span { display: inline !important; }

    /* ===== Servidores no modelo da foto (vidro transparente + servidor animado) ===== */
    .dvm-topo h1 { font-size: 30px !important; font-weight: 900 !important; color: #fff !important; }
    .dvm-topo h1 span { color: #a855f7; }
    .dvm-topo small { display: flex !important; align-items: center; gap: 7px; flex-wrap: wrap; font-size: 13px !important; color: #e9d5ff !important; }
    .dvm-topo small svg { width: 20px; height: 20px; color: #a855f7; }
    .dvm-topo small em { font-style: normal; font-weight: 800; color: #c084fc; }
    .dvm-topo .dvsv-criar { border-radius: 14px !important; background: linear-gradient(180deg, rgba(147, 51, 234, .9), rgba(107, 33, 168, .9)) !important; box-shadow: 0 0 0 1.5px rgba(192, 132, 252, .7), 0 0 18px rgba(147, 51, 234, .45) !important; }
    .dvsv-grade { grid-template-columns: 1fr !important; }
    .dvm { padding: 12px !important; border-radius: 18px !important; background: rgba(18, 8, 36, .42) !important; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px);
        border: 1.5px solid rgba(168, 85, 247, .55) !important; box-shadow: 0 0 22px rgba(147, 51, 234, .25) !important; }
    .dvm::before { display: none !important; }
    .dvm:hover { transform: none !important; }
    .dvm-cima { display: grid; grid-template-columns: 92px 1fr auto; gap: 12px; align-items: center; }
    .dvm-arte { padding-right: 12px; border-right: 1px solid rgba(168, 85, 247, .4); }
    .dvm-srv { width: 80px; height: auto; display: block; animation: dvmFlutua 3.2s ease-in-out infinite; filter: drop-shadow(0 0 10px rgba(168, 85, 247, .55)); }
    .dvm-borda { animation: dvmBorda 2.4s ease-in-out infinite; }
    .dvm-srv circle { fill: #4ade80; }
    .dvm-srv .l1 { animation: dvmPisca 1.1s steps(2) infinite; }
    .dvm-srv .l2 { animation: dvmPisca 1.7s steps(2) infinite .3s; fill: #c084fc; }
    .dvm-srv .l3 { animation: dvmPisca .8s steps(2) infinite .5s; fill: #38bdf8; }
    .dvm-scan { fill: rgba(232, 121, 249, .55); animation: dvmScan 2.2s linear infinite; }
    .dvm-dvcl { font: italic 900 22px Roboto, sans-serif; fill: #e9d5ff; stroke: #4c1d95; stroke-width: .8; }
    .dvm.off .dvm-srv circle { fill: #f87171 !important; animation: none; }
    .dvm.off .dvm-srv { animation: none; }
    @keyframes dvmFlutua { 50% { transform: translateY(-4px); } }
    @keyframes dvmPisca { 50% { opacity: .15; } }
    @keyframes dvmScan { 0% { transform: translateY(0); opacity: 0; } 15% { opacity: 1; } 85% { opacity: 1; } 100% { transform: translateY(48px); opacity: 0; } }
    @keyframes dvmBorda { 50% { stroke: #e879f9; } }
    .dvm-meio { min-width: 0; }
    .dvm-l1 { display: flex; align-items: center; gap: 8px; flex-wrap: wrap; }
    .dvm-l1 b { font-size: 19px; font-weight: 900; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 100%; }
    .dvm-st { display: inline-flex; align-items: center; gap: 5px; padding: 2px 9px; border-radius: 999px; font-size: 11px; font-weight: 800; }
    .dvm-st i { width: 7px; height: 7px; border-radius: 50%; background: currentColor; box-shadow: 0 0 6px currentColor; }
    .dvm-st.ok { color: #22c55e; border: 1.5px solid rgba(34, 197, 94, .6); background: rgba(34, 197, 94, .1); }
    .dvm-st.sus { color: #f87171; border: 1.5px solid rgba(248, 113, 113, .6); background: rgba(248, 113, 113, .1); }
    .dvm-st.can { color: #94a3b8; border: 1.5px solid rgba(148, 163, 184, .6); }
    .dvm-chips { display: flex; flex-wrap: wrap; gap: 6px; margin: 8px 0; }
    .dvm-chips span { display: inline-flex; align-items: center; gap: 5px; padding: 3px 10px; border-radius: 999px; font-size: 11.5px; font-weight: 600; color: #e9d5ff;
        background: rgba(76, 29, 149, .3); border: 1px solid rgba(168, 85, 247, .5); }
    .dvm-chips svg { width: 13px; height: 13px; color: #a855f7; }
    .dvm-chips i { color: #a855f7; cursor: pointer; }
    .dvm-barra { height: 9px; border-radius: 9px; background: rgba(0, 0, 0, .45); border: 1px solid rgba(168, 85, 247, .35); overflow: hidden; }
    .dvm-barra div { height: 100%; border-radius: 9px; background: linear-gradient(90deg, #7c3aed, #a855f7); box-shadow: 0 0 10px rgba(168, 85, 247, .7); }
    .dvm-barra.sus div { background: linear-gradient(90deg, #ef4444, #f87171); } .dvm-barra.can div { background: #475569; }
    .dvm-falta { display: flex; align-items: center; gap: 6px; margin-top: 6px; font-size: 12px; color: #e9d5ff; }
    .dvm-falta i { width: 9px; height: 9px; border-radius: 50%; background: #22c55e; box-shadow: 0 0 6px #22c55e; }
    .dvm-falta b { color: #22c55e; }
    .dvm-falta.sus i { background: #f87171; box-shadow: 0 0 6px #f87171; } .dvm-falta.sus b { color: #f87171; }
    .dvm-falta.can i { background: #94a3b8; box-shadow: none; } .dvm-falta.can b { color: #94a3b8; }
    .dvm-lado { display: flex; flex-direction: column; align-items: center; gap: 1px; padding-left: 12px; border-left: 1px solid rgba(168, 85, 247, .4); text-align: center; }
    .dvm-coroa { width: 26px; height: 26px; color: #a855f7; filter: drop-shadow(0 0 6px rgba(168, 85, 247, .7)); }
    .dvm-marca { font-style: italic; font-weight: 900; font-size: 22px; line-height: 1; background: linear-gradient(180deg, #fff, #cbd5e1 50%, #94a3b8 52%, #fff);
        -webkit-background-clip: text; background-clip: text; color: transparent; filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)); }
    .dvm-preco { display: flex; align-items: center; gap: 5px; margin-top: 4px; }
    .dvm-preco svg { width: 18px; height: 18px; color: #a855f7; }
    .dvm-preco b { font-size: 20px; font-weight: 900; color: #fff; }
    .dvm-un { font-size: 9.5px; font-weight: 800; color: #a855f7; white-space: nowrap; }
    .dvm-renova { display: flex; align-items: center; gap: 4px; margin-top: 5px; padding-top: 5px; border-top: 1px solid rgba(168, 85, 247, .35); font-size: 9.5px; color: #e9d5ff; white-space: nowrap; }
    .dvm-renova svg { width: 12px; height: 12px; }
    .dvm .dvsv-bt { display: grid !important; grid-template-columns: repeat(4, 1fr); gap: 7px !important; margin: 12px 0 0 !important; padding: 0 !important; border: 0 !important; }
    .dvm .dvsv-bt > * { height: 42px !important; display: flex !important; flex-direction: row !important; align-items: center; justify-content: center; gap: 6px; min-width: 0;
        border-radius: 12px !important; font-size: 12.5px; font-weight: 800; }
    .dvm .dvsv-bt > * span { display: inline !important; }
    .dvm .dvsv-bt > a.g { background: linear-gradient(180deg, #9333ea, #6b21a8) !important; color: #fff !important; border: 0 !important; box-shadow: 0 0 0 1.5px rgba(192, 132, 252, .6), 0 0 12px rgba(147, 51, 234, .45); }
    .dvm .dvsv-bt > a.c { background: rgba(76, 29, 149, .25) !important; color: #fff !important; border: 1.5px solid rgba(168, 85, 247, .5) !important; }
    .dvm .dvsv-bt > .x { background: rgba(120, 53, 15, .25) !important; color: #facc15 !important; border: 1.5px solid rgba(250, 204, 21, .7) !important; }
    .dvm .dvsv-bt > .d { background: rgba(127, 29, 29, .25) !important; color: #f87171 !important; border: 1.5px solid rgba(239, 68, 68, .7) !important; }
    @media (max-width: 575px) {
        .dvm-cima { grid-template-columns: 76px 1fr; }
        .dvm-srv { width: 64px; }
        .dvm-lado { grid-column: 1 / -1; flex-direction: row; flex-wrap: wrap; justify-content: center; gap: 8px; padding: 8px 0 0; border-left: 0; border-top: 1px solid rgba(168, 85, 247, .35); }
        .dvm-preco { margin: 0; }
        .dvm-renova { margin: 0; padding: 0; border: 0; }
        .dvm-coroa { width: 20px; height: 20px; }
        .dvm-marca { font-size: 18px; }
        .dvm .dvsv-bt > :not(.g) span { display: none !important; }
        .dvm .dvsv-bt > * i { font-size: 16px; }
        .dvm .dvsv-bt > a.g { font-size: 12.5px; gap: 6px; }
        .dvm .dvsv-bt { grid-template-columns: 1.6fr 1fr 1fr 1fr; }
    }
    .dvm-vazio { display: flex; flex-direction: column; align-items: center; text-align: center; gap: 6px; padding: 26px 16px; border-radius: 18px;
        background: rgba(18, 8, 36, .42); backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px); border: 1.5px solid rgba(168, 85, 247, .5); }
    .dvm-vazio-ic { color: #9333ea; filter: drop-shadow(0 0 10px rgba(147, 51, 234, .6)); }
    .dvm-vazio-ic svg { width: 76px; height: 76px; }
    .dvm-vazio b { font-size: 20px; font-weight: 900; color: #fff; }
    .dvm-vazio p { margin: 0 0 8px; font-size: 13.5px; color: #e9d5ff; }
</style>

@php
    $usados = Auth::user()->Servers->count();
    $limite = Auth::user()->server_limit;
    $cheio = $usados >= $limite;
    $periodos = ['monthly' => 'por mês', 'half-annually' => 'por 6 meses', 'quarterly' => 'por 3 meses', 'annually' => 'por ano',
                 'weekly' => 'por semana', 'daily' => 'por dia', 'hourly' => 'por hora'];
@endphp

<section class="content">
    <div class="container-fluid dvsv">

        <div class="dvsv-topo dvm-topo">
            <div class="dvm-tit">
                <h1>Meus <span>Servidores</span></h1>
                <small><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><ellipse cx="12" cy="6" rx="8" ry="3"/><path d="M4 6v6c0 1.7 3.6 3 8 3s8-1.3 8-3V6M4 12v6c0 1.7 3.6 3 8 3s8-1.3 8-3v-6"/></svg>Gerencie todos os seus servidores criados. <em>{{ $usados }} de {{ $limite }} em uso</em></small>
            </div>
            <div class="dvsv-acoes">
                <a href="{{ route('servers.create') }}"
                   class="dvsv-criar @if ($cheio) disabled @endif @cannot('user.server.create') disabled @endcannot"><i class="fas fa-plus"></i> Criar Servidor</a>
                @if ($usados > 0 && !empty($phpmyadmin_url))
                    <a href="{{ $phpmyadmin_url }}" target="_blank" class="dvsv-db"><i class="fas fa-database"></i> Banco</a>
                @endif
            </div>
        </div>

        @php $lista = $servers->filter(fn ($s) => $s->location && $s->node && $s->nest && $s->egg); @endphp

        @if ($lista->count() == 0)
            <div class="dvm-vazio">
                <span class="dvm-vazio-ic"><svg viewBox="0 0 64 64" fill="none"><rect x="6" y="8" width="40" height="12" rx="4" fill="currentColor"/><rect x="6" y="24" width="40" height="12" rx="4" fill="currentColor"/><rect x="6" y="40" width="30" height="12" rx="4" fill="currentColor"/><circle cx="13" cy="14" r="2" fill="#14061f"/><circle cx="19" cy="14" r="2" fill="#14061f"/><circle cx="13" cy="30" r="2" fill="#14061f"/><circle cx="19" cy="30" r="2" fill="#14061f"/><circle cx="13" cy="46" r="2" fill="#14061f"/><circle cx="19" cy="46" r="2" fill="#14061f"/><circle cx="47" cy="46" r="13" fill="currentColor" stroke="#14061f" stroke-width="3"/><path d="M47 39v9M47 53v.5" stroke="#14061f" stroke-width="4" stroke-linecap="round"/></svg></span>
                <b>Nenhum servidor encontrado</b>
                <p>Você ainda não criou nenhum servidor.<br>Toque no botão abaixo pra criar o seu primeiro servidor.</p>
                <a href="{{ route('servers.create') }}" class="dvsv-criar @cannot('user.server.create') disabled @endcannot"><i class="fas fa-plus"></i> Criar Servidor</a>
            </div>
        @else
            <div class="dvsv-grade">
                @foreach ($lista as $server)
                    @php
                        $p = $server->product;
                        $per = $p->billing_period;
                        $base = \Carbon\Carbon::parse($server->last_billed);
                        $prox = match ($per) {
                            'monthly' => $base->copy()->addMonth(), 'weekly' => $base->copy()->addWeek(), 'daily' => $base->copy()->addDay(),
                            'hourly' => $base->copy()->addHour(), 'quarterly' => $base->copy()->addMonths(3),
                            'half-annually' => $base->copy()->addMonths(6), 'annually' => $base->copy()->addYear(), default => null,
                        };
                        $nest = trim($server->nest);
                        if (preg_match('/^(\X)\s+(.*)$/u', $nest, $mm) && !preg_match('/[\p{L}\p{N}]/u', $mm[1])) { $nest = $mm[2]; }
                        $t = mb_strtolower($nest);
                        $icone = str_contains($t, 'pronto') ? 'fas fa-robot' : (str_contains($t, 'próprio') || str_contains($t, 'proprio') ? 'fas fa-box-open'
                               : (str_contains($t, 'telegram') || str_contains($t, 'discord') ? 'fab fa-telegram-plane' : (str_contains($t, 'site') ? 'fas fa-globe' : 'fas fa-server')));
                        $spec = "CPU: " . ($p->cpu == 0 ? 'ilimitado' : ($p->cpu / 100) . ' vCores') . "<br>RAM: " . ($p->memory == 0 ? 'ilimitada' : $p->memory . ' MB')
                              . "<br>Disco: " . ($p->disk == 0 ? 'ilimitado' : $p->disk . ' MB') . "<br>Backups: " . $p->backups;
                    @endphp
                    @php
                        $dvAgora = \Carbon\Carbon::now();
                        $dvTot = $prox ? max(1, $prox->getTimestamp() - $base->getTimestamp()) : 1;
                        $dvResta = $prox ? max(0, $prox->getTimestamp() - $dvAgora->getTimestamp()) : 0;
                        $dvPct = $prox ? max(0, min(100, round($dvResta / $dvTot * 100))) : 0;
                        $dvDias = intdiv($dvResta, 86400); $dvHoras = intdiv($dvResta % 86400, 3600);
                        $dvFalta = $dvDias >= 1 ? ($dvDias . ($dvDias == 1 ? ' dia' : ' dias')) : ($dvHoras >= 1 ? $dvHoras . ($dvHoras == 1 ? ' hora' : ' horas') : 'menos de 1 hora');
                        $dvEst = $server->suspended ? 'sus' : ($server->canceled ? 'can' : 'ok');
                        $dvCorSv = str_contains($t, 'pronto') ? ['#e879f9', '#7c3aed'] : (str_contains($t, 'próprio') || str_contains($t, 'proprio') ? ['#f59e0b', '#c2410c']
                            : (str_contains($t, 'telegram') || str_contains($t, 'discord') ? ['#38bdf8', '#1d4ed8'] : (str_contains($t, 'site') ? ['#4ade80', '#15803d'] : ['#a855f7', '#7c3aed'])));
                    @endphp
                    @php
                        $dvAgora = \Carbon\Carbon::now();
                        $dvTot = $prox ? max(1, $prox->getTimestamp() - $base->getTimestamp()) : 1;
                        $dvResta = $prox ? max(0, $prox->getTimestamp() - $dvAgora->getTimestamp()) : 0;
                        $dvPct = $prox ? max(0, min(100, round($dvResta / $dvTot * 100))) : 0;
                        $dvDias = intdiv($dvResta, 86400); $dvHoras = intdiv($dvResta % 86400, 3600);
                        $dvFalta = $dvDias >= 1 ? ($dvDias . ($dvDias == 1 ? ' dia' : ' dias')) : ($dvHoras >= 1 ? $dvHoras . ($dvHoras == 1 ? ' hora' : ' horas') : 'menos de 1 hora');
                        $dvEst = $server->suspended ? 'sus' : ($server->canceled ? 'can' : 'ok');
                    @endphp
                    <div class="dvsv-card dvm {{ $server->suspended ? 'off' : '' }}">
                        <div class="dvm-cima">
                            <div class="dvm-arte"><svg class="dvm-srv" viewBox="0 0 120 132" aria-hidden="true">
                                    <defs><linearGradient id="dvmG{{ $server->id }}" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#2a1048"/><stop offset="1" stop-color="#0d0419"/></linearGradient></defs>
                                    <polygon points="60,3 114,33 114,99 60,129 6,99 6,33" fill="rgba(10,4,22,.75)" stroke="#a855f7" stroke-width="3" class="dvm-borda"/>
                                    <g class="dvm-pilha">
                                        <g><rect x="32" y="24" width="56" height="15" rx="3" fill="url(#dvmG{{ $server->id }})" stroke="#7c3aed"/><circle class="l1" cx="40" cy="31.5" r="2"/><circle class="l2" cx="47" cy="31.5" r="2"/><rect x="58" y="29.5" width="24" height="4" rx="2" fill="#4c1d95"/></g>
                                        <g><rect x="32" y="42" width="56" height="15" rx="3" fill="url(#dvmG{{ $server->id }})" stroke="#7c3aed"/><circle class="l2" cx="40" cy="49.5" r="2"/><circle class="l3" cx="47" cy="49.5" r="2"/><rect x="58" y="47.5" width="24" height="4" rx="2" fill="#4c1d95"/></g>
                                        <g><rect x="32" y="60" width="56" height="15" rx="3" fill="url(#dvmG{{ $server->id }})" stroke="#7c3aed"/><circle class="l3" cx="40" cy="67.5" r="2"/><circle class="l1" cx="47" cy="67.5" r="2"/><rect x="58" y="65.5" width="24" height="4" rx="2" fill="#4c1d95"/></g>
                                        <rect class="dvm-scan" x="32" y="24" width="56" height="3" rx="1.5"/>
                                    </g>
                                    <path d="M52 86 l4 -6 4 5 4 -5 4 6 v4 h-16z" fill="#c084fc"/>
                                    <text x="60" y="110" text-anchor="middle" class="dvm-dvcl">DVCL</text>
                                </svg></div>
                            <div class="dvm-meio">
                                <div class="dvm-l1"><b title="{{ $server->name }}">{{ $server->name }}</b>
                                    @if ($dvEst === 'sus')<span class="dvm-st sus"><i></i>Suspenso</span>@elseif ($dvEst === 'can')<span class="dvm-st can"><i></i>Cancelado</span>@else<span class="dvm-st ok"><i></i>Ativo</span>@endif
                                </div>
                                <div class="dvm-chips">
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 15c-1.5 1.5-2 5-2 5s3.5-.5 5-2"/><path d="M9 15l-3-3c1-4 4.5-8 12-9-1 7.5-5 11-9 12z"/><circle cx="15" cy="9" r="1.5"/></svg>{{ $nest }}</span>
                                    <span><svg viewBox="0 0 24 24" fill="currentColor"><path d="M13 2 4 14h7l-1 8 9-12h-7z"/></svg>{{ $p->name }}<i class="fas fa-info-circle" data-toggle="popover" data-trigger="hover" data-html="true" data-content="{{ $spec }}"></i></span>
                                </div>
                                <div class="dvm-barra {{ $dvEst }}"><div style="width: {{ $dvEst === 'ok' ? $dvPct : 100 }}%"></div></div>
                                <div class="dvm-falta {{ $dvEst }}"><i></i>@if ($dvEst === 'sus')<b>Suspenso</b> · recarregue pra voltar @elseif ($dvEst === 'can')<b>Cancelado</b> · não renova @else<b>Ativo</b> · Faltam {{ $dvFalta }} @endif</div>
                            </div>
                            <div class="dvm-lado">
                                <svg class="dvm-coroa" viewBox="0 0 24 24" fill="currentColor"><path d="M3 8l4.5 4L12 5l4.5 7L21 8l-2 10H5z"/></svg>
                                <b class="dvm-marca">DVCL</b>
                                <div class="dvm-preco"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><ellipse cx="12" cy="6" rx="7" ry="2.8"/><path d="M5 6v6c0 1.5 3.1 2.8 7 2.8s7-1.3 7-2.8V6M5 12v6c0 1.5 3.1 2.8 7 2.8s7-1.3 7-2.8v-6"/></svg><b>{{ preg_replace('/,00$/', '', $p->display_price) }}</b></div>
                                <small class="dvm-un">DVCLcoins {{ $periodos[$per] ?? '' }}</small>
                                <span class="dvm-renova"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><rect x="3" y="5" width="18" height="16" rx="2"/><path d="M3 10h18M8 3v4M16 3v4"/></svg>Renova em: {{ $dvEst === 'ok' && $prox ? $prox->format('d/m/Y') : '—' }}</span>
                            </div>
                        </div>
                        @php
                            $dvDono = (int) Auth::id() === (int) \App\Models\User::query()->orderBy('id')->value('id');
                            $dvV = method_exists(\App\Providers\DvclServiceProvider::class, 'valorDevolvido') ? \App\Providers\DvclServiceProvider::valorDevolvido($server) : 0;
                            $dvVolta = $dvDono ? 'dono' : ($dvV > 0 ? number_format($dvV / 1000, 2, ',', '.') : '0');
                        @endphp
                        <div class="dvsv-bt">
                            <a class="g" href="{{ $pterodactyl_url }}/server/{{ $server->identifier }}" target="_blank" title="Gerenciar no painel"><i class="fas fa-terminal"></i><span>Painel</span></a>
                            <a class="c" href="{{ route('servers.show', ['server' => $server->id]) }}" title="Configurações"><i class="fas fa-sliders-h"></i><span>Gerenciar</span></a>
                            <button class="x" data-nome="{{ $server->name }}" data-bot="{{ $server->egg }}" data-plano="{{ $p->name }}" onclick="handleServerCancel('{{ $server->id }}', this);" title="Cancelar" {{ $server->suspended || $server->canceled ? 'disabled' : '' }}><i class="fas fa-ban"></i><span>Cancelar</span></button>
                            <button class="d" data-nome="{{ $server->name }}" data-bot="{{ $server->egg }}" data-plano="{{ $p->name }}" data-volta="{{ $dvVolta }}" onclick="handleServerDelete('{{ $server->id }}', this);" title="Apagar"><i class="fas fa-trash-alt"></i><span>Excluir</span></button>
                        </div>
                    </div>
                @endforeach
            </div>
        @endif
    </div>
</section>

<script>
    const dvsvEsc = (t) => String(t || '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
    const dvsvCard = (b) => `
        <div class="dvsv-alvo">
            <div class="dvsv-alvo-ico"><i class="fas fa-server"></i></div>
            <div class="dvsv-alvo-txt"><b>${dvsvEsc(b.dataset.nome)}</b><span>${dvsvEsc(b.dataset.bot)} • ${dvsvEsc(b.dataset.plano)}</span></div>
        </div>`;
    const dvsvAviso = (opts) => Swal.fire({
        buttonsStyling: false, reverseButtons: true, showCancelButton: true, focusCancel: true,
        customClass: { popup: 'dvsv-pop', title: 'dvsv-pop-tit', htmlContainer: 'dvsv-pop-txt', confirmButton: 'dvsv-pop-sim ' + (opts.cor || ''), cancelButton: 'dvsv-pop-nao', actions: 'dvsv-pop-bts' },
        ...opts
    });
    const dvsvVolta = (v) => v === 'dono'
        ? `<div class="dvsv-volta"><i class="fas fa-crown"></i><span>Você é o dono: nenhuma DVCLcoin se perde.</span></div>`
        : (v && v !== '0'
            ? `<div class="dvsv-volta"><i class="fas fa-coins"></i><span><b>${dvsvEsc(v)} DVCLcoins</b> voltam pro seu saldo (parte dos dias que você não usou).</span></div>`
            : `<div class="dvsv-volta nao"><i class="fas fa-coins"></i><span>Nenhuma DVCLcoin volta: o período pago já foi usado.</span></div>`);
    const dvsvErro = () => dvsvAviso({ title: 'Algo deu errado', html: 'Tente de novo em alguns segundos.', showCancelButton: false, confirmButtonText: 'Entendi' });

    const handleServerCancel = (serverId, b) => {
        dvsvAviso({
            title: 'Cancelar este servidor?',
            html: dvsvCard(b) + `<p>Ele continua <b>ligado até o fim do período</b> que já foi pago. Depois disso é suspenso e para de cobrar.</p>`,
            confirmButtonText: 'Sim, cancelar', cancelButtonText: 'Voltar', cor: 'amarelo'
        }).then((r) => {
            if (!r.isConfirmed) return;
            fetch("{{ route('servers.cancel', '') }}" + '/' + serverId, { method: 'PATCH', headers: { 'X-CSRF-TOKEN': '{{ csrf_token() }}' } })
                .then(() => window.location.reload()).catch(dvsvErro);
        });
    }
    const handleServerDelete = (serverId, b) => {
        dvsvAviso({
            title: 'Apagar este servidor?',
            html: dvsvCard(b) + `<p>Todos os arquivos dele serão <b>apagados para sempre</b>.</p>${dvsvVolta(b.dataset.volta)}
                  <label class="dvsv-conf">Pra confirmar, digite o nome do servidor:<input id="dvsvNomeConf" autocomplete="off" placeholder="${dvsvEsc(b.dataset.nome)}"></label>`,
            confirmButtonText: 'Apagar de vez', cancelButtonText: 'Voltar', cor: 'vermelho',
            didOpen: () => {
                const bt = Swal.getConfirmButton(), inp = document.getElementById('dvsvNomeConf');
                bt.disabled = true;
                inp.addEventListener('input', () => { bt.disabled = inp.value.trim() !== String(b.dataset.nome).trim(); });
                inp.focus();
            }
        }).then((r) => {
            if (!r.isConfirmed) return;
            fetch("{{ route('servers.destroy', '') }}" + '/' + serverId, { method: 'DELETE', headers: { 'X-CSRF-TOKEN': '{{ csrf_token() }}' } })
                .then(() => window.location.reload()).catch(dvsvErro);
        });
    }
    document.addEventListener('DOMContentLoaded', () => { $('[data-toggle="popover"]').popover(); });
</script>
@endsection
FIMDVCL
mkdir -p "$(dirname "$L/themes/DVCL/views/servers/create.blade.php")"
cat > "$L/themes/DVCL/views/servers/create.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
<style>
    [x-cloak] { display: none !important; }
    .dvc-topo { display: flex; align-items: center; gap: 12px; padding: 16px 16px 6px; }
    .dvc-topo-ico { flex: none; width: 44px; height: 44px; border-radius: 13px; display: grid; place-items: center; color: #fff;
        background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 6px 18px rgba(168, 85, 247, .45); }
    .dvc-topo-ico svg { width: 23px; height: 23px; }
    .dvc-topo h2 { margin: 0; font-size: 1.2rem; font-weight: 900; color: #fff; letter-spacing: .2px; }
    .dvc-topo p { margin: 2px 0 0; font-size: .8rem; color: #b9a6dd; }
    .dvc-trilha { display: flex; gap: 6px; padding: 10px 16px 4px; }
    .dvc-trilha > div { flex: 1; display: flex; align-items: center; gap: 6px; padding: 7px 8px; border-radius: 10px;
        background: rgba(168, 85, 247, .07); border: 1px solid rgba(192, 132, 252, .14); color: #8e7bb5; font-size: .76rem; font-weight: 800; transition: .25s; }
    .dvc-trilha i { font-style: normal; flex: none; width: 20px; height: 20px; border-radius: 50%; display: grid; place-items: center;
        font-size: .7rem; background: rgba(168, 85, 247, .18); color: #d8b4fe; transition: .25s; }
    .dvc-trilha .agora { color: #fff; border-color: rgba(232, 121, 249, .7); background: rgba(168, 85, 247, .2); box-shadow: 0 0 14px rgba(232, 121, 249, .3); }
    .dvc-trilha .agora i { background: linear-gradient(135deg, #a855f7, #e879f9); color: #fff; }
    .dvc-trilha .feito { color: #bbf7d0; border-color: rgba(74, 222, 128, .35); }
    .dvc-trilha .feito i { background: #22c55e; color: #052e16; font-size: 0; }
    .dvc-trilha .feito i::before { content: ""; width: 10px; height: 6px; border: solid #052e16; border-width: 0 0 2.5px 2.5px; transform: rotate(-45deg) translate(1px, -1px); }

    .card-body:has(.dvc-bloco) { padding-top: 10px !important; }
    .dvc-bloco { position: relative; margin: 0 0 12px; padding: 13px 13px 12px; border-radius: 16px;
        background: rgba(10, 4, 22, .55); border: 1px solid rgba(192, 132, 252, .16); transition: border-color .25s, box-shadow .25s; }
    .dvc-bloco.agora { border-color: rgba(232, 121, 249, .6); box-shadow: 0 0 0 3px rgba(168, 85, 247, .12), 0 8px 26px rgba(124, 58, 237, .22); }
    .dvc-tit { display: flex !important; align-items: center; gap: 8px; margin: 0 0 9px !important; font-size: .95rem !important; font-weight: 900 !important; color: #fff !important; }
    .dvc-tit > i { font-style: normal; flex: none; width: 22px; height: 22px; border-radius: 7px; display: grid; place-items: center; font-size: .75rem;
        background: linear-gradient(135deg, #a855f7, #e879f9); color: #fff; }
    .dvc-dica { display: block; margin-top: 7px; font-size: .74rem; color: #a993cf; line-height: 1.4; }
    .dvc-dica b { color: #e9d5ff; }

    .dvc-campo { position: relative; }
    .dvc-campo > svg { position: absolute; left: 13px; top: 50%; width: 17px; height: 17px; transform: translateY(-50%); color: #c084fc; pointer-events: none; }
    .dvc-campo input.form-control { height: 46px; padding-left: 40px !important; padding-right: 40px !important; border-radius: 12px !important; font-size: 15px !important;
        background: rgba(0, 0, 0, .45) !important; border: 1.5px solid rgba(192, 132, 252, .35) !important; color: #fff !important; }
    .dvc-campo input.form-control::placeholder { color: #8b78b0; }
    .dvc-campo input.form-control:focus { border-color: #e879f9 !important; box-shadow: 0 0 0 3px rgba(232, 121, 249, .2) !important; }
    .dvc-bloco.agora .dvc-campo input.form-control:not(:focus) { animation: dvcPulsa 1.8s ease-in-out infinite; }
    .dvc-ok { position: absolute; right: 11px; top: 50%; transform: translateY(-50%); width: 22px; height: 22px; border-radius: 50%;
        display: grid; place-items: center; background: #22c55e; color: #052e16; }
    .dvc-ok svg { width: 13px; height: 13px; }
    .dvc-campo.treme { animation: dvcTreme .4s; }
    .dvc-campo.treme input.form-control { border-color: #f87171 !important; }
    @keyframes dvcPulsa { 0%, 100% { box-shadow: 0 0 0 0 rgba(232, 121, 249, 0); } 50% { box-shadow: 0 0 0 4px rgba(232, 121, 249, .22); } }
    @keyframes dvcTreme { 20%, 60% { transform: translateX(-6px); } 40%, 80% { transform: translateX(6px); } }

    .dvc-toque { margin-left: auto; display: inline-flex; align-items: center; gap: 4px; padding: 3px 9px 3px 7px; border-radius: 99px; font-style: normal;
        font-size: .68rem; font-weight: 800; color: #fff; background: rgba(232, 121, 249, .22); border: 1px solid rgba(232, 121, 249, .5); animation: dvcPulsa 1.8s infinite; }
    .dvc-toque svg { width: 13px; height: 13px; }

    .dvc-cats { gap: 9px !important; }
    .dvc-cats .dv-cat { position: relative; padding: 13px 9px 11px !important; gap: 5px !important; border-radius: 14px !important; cursor: pointer;
        border: 1.5px solid rgba(192, 132, 252, .22) !important; background: rgba(20, 8, 40, .7) !important; }
    .dvc-cats .dv-cat .dv-ico { width: 44px !important; height: 44px !important; border-radius: 13px !important; }
    .dvc-cats .dv-cat .dv-ico svg { width: 23px !important; height: 23px !important; }
    .dvc-cats .dv-cat b { font-size: .86rem !important; line-height: 1.2; }
    .dvc-cats .dv-cat small { font-size: .7rem !important; line-height: 1.3; }
    .dvc-escolher { margin-top: 4px; padding: 4px 12px; border-radius: 99px; font-size: .68rem; font-weight: 900; letter-spacing: .4px;
        color: #e9d5ff; background: rgba(168, 85, 247, .16); border: 1px solid rgba(192, 132, 252, .35); }
    .dvc-marca { position: absolute; top: 8px; right: 8px; width: 19px; height: 19px; border-radius: 50%;
        border: 1.5px solid rgba(192, 132, 252, .45); display: grid; place-items: center; color: transparent; transition: .2s; }
    .dvc-marca svg { width: 11px; height: 11px; }
    .dvc-cats .dv-cat.ativo { border-color: #e879f9 !important; background: linear-gradient(160deg, rgba(124, 58, 237, .45), rgba(192, 38, 211, .2)) !important; }
    .dvc-cats .dv-cat.ativo .dvc-marca { background: #22c55e; border-color: #22c55e; color: #052e16; }
    .dvc-cats .dv-cat.ativo .dvc-escolher { color: #fff; background: linear-gradient(90deg, #a855f7, #e879f9); border-color: transparent; }

    .dvc-sub { margin-top: 12px; }
    .dvc-sub-tit { display: block; font-size: .82rem !important; font-weight: 800 !important; color: #e9d5ff !important; margin-bottom: 6px !important; }
    .dvc-sub .custom-select, .dvc-local .custom-select { height: 44px; border-radius: 12px !important; border: 1.5px solid rgba(232, 121, 249, .55) !important; font-weight: 700; }
    .dvc-fim { text-align: left; }
    .dvc-seta { display: flex; justify-content: center; margin-top: 6px; color: #e879f9; animation: dvcDesce 1.4s ease-in-out infinite; }
    .dvc-seta svg { width: 22px; height: 22px; }
    @keyframes dvcDesce { 0%, 100% { transform: translateY(0); opacity: .6; } 50% { transform: translateY(5px); opacity: 1; } }
    #dvcPlanos { scroll-margin-top: 70px; }
    /* ===== Tipos em lista, ícone em hexágono (modelo 1 + 2) ===== */
    .dvc-cats { display: grid !important; grid-template-columns: 1fr !important; gap: 7px !important; }
    .dvc-cats .dv-cat { display: grid !important; grid-template-columns: auto 1fr auto; grid-template-rows: auto auto; align-items: center; column-gap: 11px !important; row-gap: 0 !important;
        text-align: left !important; padding: 8px 12px 8px 10px !important; border-radius: 14px !important;
        background: rgba(14, 6, 28, .55) !important; border: 1.5px solid color-mix(in srgb, var(--a) 40%, transparent) !important; }
    .dvc-cats .dv-cat .dv-ico { grid-row: 1 / 3; grid-column: 1; width: 42px !important; height: 48px !important; border-radius: 0 !important; margin: 0 !important;
        clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%); background: linear-gradient(135deg, var(--a), var(--b)) !important; color: #fff !important; border: 0 !important; box-shadow: none !important; }
    .dvc-cats .dv-cat .dv-ico svg { width: 20px !important; height: 20px !important; }
    .dvc-cats .dv-cat b { grid-column: 2; font-style: italic; font-weight: 900; font-size: 15px !important; color: #fff; }
    .dvc-cats .dv-cat small { grid-column: 2; font-style: italic; font-size: 11px !important; color: #c4b5fd !important; }
    .dvc-cats .dv-cat .dvc-escolher { display: none !important; }
    .dvc-cats .dv-cat .dvc-marca { position: static !important; grid-row: 1 / 3; grid-column: 3; width: 22px !important; height: 22px !important; border: 2px solid color-mix(in srgb, var(--a) 60%, transparent) !important; }
    .dvc-cats .dv-cat.ativo { background: linear-gradient(110deg, color-mix(in srgb, var(--a) 35%, transparent), rgba(14, 6, 28, .6)) !important; border-color: var(--a) !important;
        box-shadow: 0 0 16px color-mix(in srgb, var(--a) 35%, transparent); }
    .dvc-cats .dv-cat.ativo .dv-ico { filter: drop-shadow(0 0 8px var(--a)); }
    .dvc-cats .dv-cat.ativo .dvc-marca { background: #22c55e !important; border-color: #22c55e !important; }

    /* ===== PLANOS no estilo da arte DVCL ===== */
    .dvp-lista .dvq { margin: 0; }
    .dvq { position: relative; padding: 9px 10px; border-radius: 15px;
        background: linear-gradient(100deg, color-mix(in srgb, var(--c) 26%, transparent), rgba(14, 6, 28, .5) 55%, color-mix(in srgb, var(--c) 14%, transparent));
        backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); border: 1.5px solid color-mix(in srgb, var(--c2) 65%, transparent);
        box-shadow: 0 0 16px color-mix(in srgb, var(--c) 30%, transparent); }
    .dvq-t1 { display: flex; align-items: center; gap: 9px; }
    .dvq-hx { flex: none; width: 40px; height: 44px; display: grid; place-items: center; clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%);
        background: linear-gradient(135deg, var(--c), var(--c2)); }
    .dvq-hx svg { width: 19px; height: 19px; }
    .dvq-nm { flex: 1; min-width: 0; }
    .dvq-nm small { display: block; font-style: italic; font-weight: 900; font-size: 10px; letter-spacing: .4px; text-transform: uppercase; color: var(--c2);
        white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvq-nm b, .dvq-pr b { font-style: italic; font-weight: 900; background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%);
        -webkit-background-clip: text; background-clip: text; color: transparent; filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)) drop-shadow(0 0 8px rgba(192, 132, 252, .4)); }
    .dvq-nm b { display: block; font-size: 19px; line-height: 1.05; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvq-pr { text-align: right; line-height: 1; }
    .dvq-pr b { font-size: 20px; }
    .dvq-pr small { display: block; margin-top: 2px; font-style: italic; font-weight: 900; font-size: 9px; color: #fbbf24; }
    .dvq-sp { display: flex; gap: 4px; margin: 8px 0; }
    .dvq-sp span { flex: 1; min-width: 0; display: flex; flex-direction: column; align-items: center; gap: 1px; padding: 5px 2px; border-radius: 9px;
        background: rgba(0, 0, 0, .4); border: 1px solid rgba(255, 255, 255, .08); }
    .dvq-sp svg { width: 13px; height: 13px; color: var(--c2); }
    .dvq-sp b { font-style: italic; font-weight: 900; font-size: 11px; color: #fff; white-space: nowrap; max-width: 100%; overflow: hidden; text-overflow: ellipsis; }
    .dvq-sp em { font-style: normal; font-size: 7.5px; font-weight: 800; letter-spacing: .3px; color: #a993cf; text-transform: uppercase; }
    .dvq-t3 { display: flex; align-items: center; gap: 8px; }
    .dvq-sd { flex: 1; min-width: 0; }
    .dvq-barra { height: 4px; border-radius: 9px; background: rgba(0, 0, 0, .45); overflow: hidden; }
    .dvq-barra div { height: 100%; background: linear-gradient(90deg, #a855f7, #e879f9); }
    .dvq-sd p { margin: 3px 0 0; font-style: italic; font-weight: 800; font-size: 9.5px; color: #c4b5fd; }
    .dvq-sd p b { color: #4ade80; }
    .dvq.falta .dvq-barra div { background: linear-gradient(90deg, #f59e0b, #f87171); }
    .dvq.falta .dvq-sd p b { color: #f87171; }
    .dvq-bt { flex: none; display: flex; align-items: center; gap: 5px; height: 34px; padding: 0 13px; border: 0; border-radius: 10px; cursor: pointer;
        font-style: italic; font-weight: 900; font-size: 13px; color: #fff !important; text-decoration: none !important;
        background: linear-gradient(180deg, #9333ea, #6b21a8); box-shadow: 0 0 0 1.5px rgba(232, 121, 249, .7), 0 0 12px rgba(168, 85, 247, .5); }
    .dvq-bt svg { width: 14px; height: 14px; }
    .dvq-bt.loja { background: linear-gradient(180deg, #f43f5e, #be123c); box-shadow: 0 0 0 1.5px rgba(251, 113, 133, .7), 0 0 12px rgba(244, 63, 94, .5); }
    .dvq-bt.off { opacity: .45; pointer-events: none; }

    /* ===== PLANOS compactos ===== */
    .dvp-lista { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 12px; }
    .dvp-lista .dvp { margin: 0; }
    .dvp-bt { cursor: pointer; text-decoration: none !important; }
    .dvp-bt.off { opacity: .45; pointer-events: none; background: rgba(255, 255, 255, .06); box-shadow: none; color: #b9a6dd; }
    .dvp-nome h4 { color: #fff; }
    .dvp-ico svg, .dvp-it i svg { display: block; }
    .dvp{margin:0 0 12px;border-radius:18px;padding:1.2px;background:linear-gradient(140deg,rgba(192,132,252,.65),rgba(76,29,149,.25) 45%,rgba(232,121,249,.5));box-shadow:0 10px 26px rgba(0,0,0,.4)}
    .dvp-in{border-radius:17px;overflow:hidden;background:rgba(14,6,28,.9);padding:11px 12px 12px}
    .dvp-topo{display:flex;gap:10px;align-items:center}
    .dvp-ico{flex:none;width:36px;height:36px;border-radius:11px;display:grid;place-items:center;background:linear-gradient(135deg,#7c3aed,#c026d3);box-shadow:0 5px 14px rgba(168,85,247,.4)}
    .dvp-ico svg{width:19px;height:19px}
    .dvp-nome{flex:1;min-width:0}
    .dvp-nome h4{margin:0;font-size:1rem;font-weight:900;line-height:1.15}
    .dvp-nome p{margin:1px 0 0;font-size:.7rem;color:#b9a6dd;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
    .dvp-lim{flex:none;font-size:.62rem;font-weight:800;padding:3px 8px;border-radius:999px;color:#e9d5ff;background:rgba(168,85,247,.16);border:1px solid rgba(192,132,252,.32);white-space:nowrap}
    .dvp-lim b{color:#fff}
    .dvp-grade{display:grid;grid-template-columns:repeat(3,1fr);gap:5px;margin-top:10px}
    .dvp-it{display:flex;align-items:center;gap:6px;padding:6px 7px;border-radius:10px;background:rgba(168,85,247,.08);border:1px solid rgba(192,132,252,.14);min-width:0}
    .dvp-it i{flex:none;display:grid;place-items:center;width:22px;height:22px;border-radius:7px;color:#d8b4fe;background:rgba(168,85,247,.18)}
    .dvp-it i svg{width:13px;height:13px}
    .dvp-it div{min-width:0;line-height:1.05}
    .dvp-it b{display:block;font-size:.8rem;font-weight:900;white-space:nowrap;overflow:hidden;text-overflow:ellipsis}
    .dvp-it small{display:block;font-size:.55rem;font-weight:800;letter-spacing:.3px;text-transform:uppercase;color:#8e7bb5}
    .dvp-it.ilim b{background:linear-gradient(90deg,#c084fc,#f0abfc);-webkit-background-clip:text;color:transparent}
    .dvp-baixo{display:flex;align-items:center;gap:10px;margin-top:10px}
    .dvp-preco{flex:1;min-width:0}
    .dvp-preco strong{font-size:1.25rem;font-weight:900;line-height:1}
    .dvp-preco strong em{font-style:normal;font-size:.62rem;font-weight:800;color:#c4b5fd;margin-left:3px;letter-spacing:.3px}
    .dvp-barra{height:4px;margin-top:5px;border-radius:9px;background:rgba(0,0,0,.45);overflow:hidden}
    .dvp-barra div{height:100%;background:linear-gradient(90deg,#a855f7,#e879f9)}
    .dvp-preco p{margin:3px 0 0;font-size:.62rem;color:#9f8cc8}
    .dvp-preco p b{color:#86efac}
    .dvp.falta .dvp-barra div{background:linear-gradient(90deg,#f59e0b,#f87171)}
    .dvp.falta .dvp-preco p b{color:#fca5a5}
    .dvp-bt{flex:none;display:flex;align-items:center;gap:6px;height:38px;padding:0 14px;border:0;border-radius:11px;font:inherit;font-size:.82rem;font-weight:900;color:#fff;background:linear-gradient(135deg,#7c3aed,#c026d3);box-shadow:0 6px 16px rgba(168,85,247,.4)}
    .dvp-bt svg{width:15px;height:15px}
    .dvp-bt.loja{background:linear-gradient(135deg,#f59e0b,#ec4899);box-shadow:0 6px 16px rgba(236,72,153,.32)}


    .dvc-item { display: contents; }
    .dvc-grupo { display: flex; align-items: center; gap: 7px; margin: 6px 2px 0; font-size: .78rem; font-weight: 900; color: #fff; letter-spacing: .2px; }
    .dvc-grupo i { width: 8px; height: 8px; border-radius: 50%; background: var(--g); box-shadow: 0 0 8px var(--g); }
    .dvc-grupo span { font-size: .68rem; font-weight: 700; color: #a993cf; }
    .dvc-grupo:first-child { margin-top: 0; }
    .dvc-bot-txt em.dvc-por { color: #7dd3fc; background: rgba(56, 189, 248, .12); border-color: rgba(56, 189, 248, .35); }
    .dvc-admin { display: flex; align-items: center; justify-content: center; gap: 6px; margin-top: 9px; padding: 9px; border-radius: 12px; font-size: .76rem; font-weight: 800;
        color: #f5d0fe !important; text-decoration: none !important; border: 1.5px dashed rgba(232, 121, 249, .5); background: rgba(168, 85, 247, .08); }
    .dvc-admin svg { width: 15px; height: 15px; }
    .dvc-envio { margin-top: 12px; padding: 12px; border-radius: 14px; background: rgba(5, 2, 12, .45); border: 1px solid rgba(192, 132, 252, .22); }
    .dvc-modos { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-bottom: 12px; }
    .dvc-modos button { display: flex; flex-direction: column; align-items: center; gap: 3px; padding: 11px 6px; border-radius: 13px; cursor: pointer; font: inherit; color: #fff;
        background: rgba(20, 8, 40, .8); border: 1.5px solid rgba(192, 132, 252, .25); }
    .dvc-modos button svg { width: 22px; height: 22px; color: #e879f9; margin-bottom: 2px; }
    .dvc-modos button b { font-size: .84rem; font-weight: 900; }
    .dvc-modos button small { font-size: .66rem; color: #b9a6dd; }
    .dvc-modos button.ativo { border-color: #e879f9; background: linear-gradient(135deg, rgba(124, 58, 237, .5), rgba(192, 38, 211, .25)); box-shadow: 0 0 14px rgba(232, 121, 249, .3); }
    .dvc-linkbox .dvc-campo { margin-bottom: 2px; }
    .dvc-check { display: flex; align-items: center; gap: 9px; margin: 11px 0 0; font-size: .8rem; font-weight: 700; color: #e9d5ff; cursor: pointer; }
    .dvc-check input { position: absolute; opacity: 0; }
    .dvc-check span { flex: none; width: 20px; height: 20px; border-radius: 6px; border: 1.5px solid rgba(192, 132, 252, .55); background: rgba(0, 0, 0, .4); display: grid; place-items: center; }
    .dvc-check input:checked + span { background: linear-gradient(135deg, #a855f7, #e879f9); border-color: transparent; }
    .dvc-check input:checked + span::after { content: ""; width: 9px; height: 5px; border: solid #fff; border-width: 0 0 2.4px 2.4px; transform: rotate(-45deg) translate(1px, -1px); }
    .dvc-priv { display: grid; gap: 8px; margin-top: 9px; }
    .dvc-priv .form-control { height: 42px; border-radius: 11px !important; background: rgba(0, 0, 0, .45) !important; border: 1.5px solid rgba(192, 132, 252, .35) !important; color: #fff !important; }

    .dvc-sub-tit { font-size: .86rem !important; margin-bottom: 8px !important; }
    .dvc-bots { display: grid; gap: 8px; }
    .dvc-bot { position: relative; display: flex; align-items: center; gap: 11px; width: 100%; padding: 10px 38px 10px 10px; text-align: left; cursor: pointer;
        border-radius: 14px; border: 1.5px solid rgba(192, 132, 252, .22); background: rgba(20, 8, 40, .75); color: #fff; font: inherit; transition: .2s; }
    .dvc-bot:hover { border-color: rgba(232, 121, 249, .6); }
    .dvc-bot.ativo { border-color: #e879f9; background: linear-gradient(120deg, rgba(124, 58, 237, .45), rgba(192, 38, 211, .18)); box-shadow: 0 6px 20px rgba(168, 85, 247, .3); }
    .dvc-bot.ativo .dvc-marca { background: #22c55e; border-color: #22c55e; color: #052e16; }
    .dvc-bot .dvc-marca { top: 50%; right: 11px; transform: translateY(-50%); }
    .dvc-av { flex: none; width: 46px; height: 46px; border-radius: 14px; display: grid; place-items: center; font-size: 1.3rem; font-weight: 900; color: #fff;
        background: linear-gradient(135deg, hsl(var(--h) 85% 62%), hsl(calc(var(--h) + 40) 80% 45%)); box-shadow: 0 4px 14px hsla(var(--h), 80%, 55%, .45), inset 0 0 0 1px rgba(255, 255, 255, .25); }
    .dvc-av svg { width: 24px; height: 24px; }
    .dvc-bot-txt { min-width: 0; display: block; }
    .dvc-bot-txt b { display: inline; font-size: .95rem; font-weight: 900; }
    .dvc-bot-txt em { display: inline-block; margin-left: 6px; padding: 1px 7px; border-radius: 99px; font-style: normal; font-size: .62rem; font-weight: 800; vertical-align: 2px;
        color: #86efac; background: rgba(34, 197, 94, .12); border: 1px solid rgba(34, 197, 94, .35); }
    .dvc-bot-txt small { display: block; margin-top: 3px; font-size: .72rem; line-height: 1.35; color: #b9a6dd; }
    .dvc-guia { margin-top: 10px; padding: 11px 12px 10px; border-radius: 14px; background: rgba(56, 189, 248, .06); border: 1px solid rgba(56, 189, 248, .3); }
    .dvc-guia-tit { display: flex; align-items: center; gap: 7px; font-size: .82rem; font-weight: 900; color: #e0f2fe; margin-bottom: 7px; }
    .dvc-guia-tit svg { width: 17px; height: 17px; color: #38bdf8; }
    .dvc-guia ol { margin: 0; padding: 0; list-style: none; counter-reset: g; display: grid; gap: 6px; }
    .dvc-guia li { counter-increment: g; position: relative; padding-left: 27px; font-size: .76rem; line-height: 1.42; color: #cbd5e1; }
    .dvc-guia li::before { content: counter(g); position: absolute; left: 0; top: 0; width: 19px; height: 19px; border-radius: 6px; display: grid; place-items: center;
        font-size: .66rem; font-weight: 900; color: #0c1a2a; background: #38bdf8; }
    .dvc-guia li b { color: #fff; }
    .dvc-guia-pe { margin-top: 8px; padding-top: 7px; border-top: 1px dashed rgba(56, 189, 248, .25); font-size: .7rem; color: #94a3b8; }
    .dvc-guia-pe b { color: #e0f2fe; }

</style>
    <!-- CONTENT HEADER -->
    <section class="content-header">
        <div class="container-fluid">
            <div class="mb-2 row">
                <div class="col-sm-6">
                    <h1>{{ __('Servers') }}</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a href="{{ route('home') }}">{{ __('Dashboard') }}</a></li>
                        <li class="breadcrumb-item"><a href="{{ route('servers.index') }}">{{ __('Servers') }}</a>
                        <li class="breadcrumb-item"><a class="text-muted"
                                href="{{ route('servers.create') }}">{{ __('Create') }}</a>
                        </li>
                    </ol>
                </div>
            </div>
        </div>
    </section>
    <!-- END CONTENT HEADER -->

    <!-- MAIN CONTENT -->
    <section x-data="serverApp()" class="content">
        <div class="container-xxl">
            <!-- FORM -->
            <form action="{{ route('servers.store') }}" x-on:submit="submitClicked = true" method="post"
                class="row justify-content-center" id="serverForm">
                @csrf
                <div class="col-xl-6 col-lg-8 col-md-8 col-sm-10">
                    <div class="card">
                        <div class="dvc-topo">
                            <div class="dvc-topo-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="18" height="7" rx="2"/><rect x="3" y="14" width="18" height="7" rx="2"/><path d="M7 6.5h.01M7 17.5h.01"/><path d="M15 17.5h4M17 15.5v4"/></svg></div>
                            <div>
                                <h2>Criar servidor</h2>
                                <p>São só 3 passos, leva menos de 1 minuto.</p>
                            </div>
                        </div>
                        <div class="dvc-trilha">
                            <div :class="dvcPasso() > 1 ? 'feito' : (dvcPasso() == 1 ? 'agora' : '')"><i>1</i><span>Nome</span></div>
                            <div :class="dvcPasso() > 2 ? 'feito' : (dvcPasso() == 2 ? 'agora' : '')"><i>2</i><span>Tipo</span></div>
                            <div :class="dvcPasso() == 3 ? 'agora' : ''"><i>3</i><span>Plano</span></div>
                        </div>
                        @if (!$server_creation_enabled)
                            <div class="p-2 m-2 alert alert-warning">
                                {{ __('The creation of new servers has been disabled for regular users, enable it again') }}
                                <a href="{{ route('admin.settings.index', '#Server') }}">{{ __('here') }}</a>.
                            </div>
                        @endif
                        @if ($productCount === 0 || $nodeCount === 0 || count($nests) === 0 || count($eggs) === 0)
                            <div class="p-2 m-2 alert alert-danger">
                                <h5><i class="icon fas fa-exclamation-circle"></i>{{ __('Error!') }}</h5>
                                <p class="pl-4">
                                    @if (Auth::user()->hasRole('Admin'))
                                        {{ __('Make sure to link your products to nodes and eggs.') }} <br>
                                        {{ __('There has to be at least 1 valid product for server creation') }}
                                        <a href="{{ route('admin.overview.sync') }}">{{ __('Sync now') }}</a>
                                    @endif

                                </p>
                                <ul>
                                    @if ($productCount === 0)
                                        <li> {{ __('No products available!') }}</li>
                                    @endif

                                    @if ($nodeCount === 0)
                                        <li>{{ __('No nodes have been linked!') }}</li>
                                    @endif

                                    @if (count($nests) === 0)
                                        <li>{{ __('No nests available!') }}</li>
                                    @endif

                                    @if (count($eggs) === 0)
                                        <li>{{ __('No eggs have been linked!') }}</li>
                                    @endif
                                </ul>
                            </div>
                        @endif


                        <div x-show="loading" class="overlay dark">
                            <i class="fas fa-2x fa-sync-alt"></i>
                        </div>

                        <div class="card-body">
                            @if ($errors->any())
                                <div class="alert alert-danger">
                                    <ul class="pl-3 list-group">
                                        @foreach ($errors->all() as $error)
                                            <li>{{ $error }}</li>
                                        @endforeach
                                    </ul>
                                </div>
                            @endif

                            <div class="dvc-bloco" :class="dvcPasso() == 1 ? 'agora' : ''">
                                <label for="name" class="dvc-tit"><i>1</i>Dê um nome ao servidor</label>
                                <div class="dvc-campo">
                                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/></svg>
                                    <input x-model="name" id="name" name="name" type="text" required="required" autocomplete="off"
                                        placeholder="Toque aqui e digite. Ex: Meu bot"
                                        class="form-control @error('name') is-invalid @enderror">
                                    <b class="dvc-ok" x-show="name && String(name).trim()" x-cloak><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5"/></svg></b>
                                </div>
                                <small class="dvc-dica">Só você vê esse nome. Serve pra reconhecer o servidor depois.</small>
                                @error('name')
                                    <div class="invalid-feedback">
                                        {{ $message }}
                                    </div>
                                @enderror
                            </div>
                            @php
                                $dvIcone = function ($nome) {
                                    $n = mb_strtolower($nome);
                                    if (str_contains($n, 'pronto')) return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="8" width="16" height="12" rx="3"/><path d="M12 8V4M9 4h6"/><circle cx="9" cy="13.5" r="1.6"/><circle cx="15" cy="13.5" r="1.6"/><path d="M9.5 17.3h5M2 12.5v3.5M22 12.5v3.5"/></svg>';
                                    if (str_contains($n, 'próprio') || str_contains($n, 'proprio')) return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M3 7.5 12 3l9 4.5-9 4.5-9-4.5Z"/><path d="M3 7.5v9L12 21l9-4.5v-9"/><path d="M12 12v9M7.5 5.2l9 4.6"/></svg>';
                                    if (str_contains($n, 'telegram') || str_contains($n, 'discord')) return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><path d="M22 3 2 10.5l7.5 3L12.5 21 22 3Z"/><path d="m9.5 13.5 5.5-5.5"/></svg>';
                                    if (str_contains($n, 'site')) return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3.2 3.6 3.2 14.4 0 18M12 3c-3.2 3.6-3.2 14.4 0 18"/></svg>';
                                    return '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4M7 8.5l2.2 2-2.2 2M11.5 12.5h4"/></svg>';
                                };
                            @endphp
                            <div class="dvc-bloco" :class="dvcPasso() == 2 ? 'agora' : ''">
                                <div class="dvc-tit"><i>2</i>Toque no que vai hospedar
                                    <em class="dvc-toque" x-show="!selectedNest || selectedNest === 'null'"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 11V5.5a1.5 1.5 0 0 1 3 0V10"/><path d="M12 10V8.5a1.5 1.5 0 0 1 3 0V11"/><path d="M15 11v-1a1.5 1.5 0 0 1 3 0v4.5a6.5 6.5 0 0 1-6.5 6.5h-.5a6 6 0 0 1-5.2-3l-2.3-4a1.5 1.5 0 0 1 2.6-1.5L9 15"/></svg>Escolha 1</em>
                                </div>
                                <div class="dv-cats dvc-cats">
                                    @foreach ($nests as $nest)
                                        @php
                                            $dvN = mb_strtolower($nest->name);
                                            $dvCorCat = str_contains($dvN, 'pronto') ? ['#e879f9', '#a21caf'] : (str_contains($dvN, 'próprio') || str_contains($dvN, 'proprio') ? ['#f59e0b', '#c2410c']
                                                : (str_contains($dvN, 'telegram') || str_contains($dvN, 'discord') ? ['#38bdf8', '#1d4ed8'] : (str_contains($dvN, 'site') ? ['#4ade80', '#15803d'] : ['#a855f7', '#7c3aed'])));
                                        @endphp
                                        <button type="button" class="dv-cat" style="--a:{{ $dvCorCat[0] }};--b:{{ $dvCorCat[1] }}"
                                            :class="selectedNest == '{{ $nest->id }}' ? 'ativo' : ''"
                                            @click="selectedNest = '{{ $nest->id }}'; setEggs();">
                                            <span class="dvc-marca"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5"/></svg></span>
                                            <span class="dv-ico">{!! $dvIcone($nest->name) !!}</span>
                                            <b>{{ trim(preg_replace('/^[^\p{L}\p{N}]+/u', '', $nest->name)) }}</b>
                                            <small>{{ $nest->description }}</small>
                                            <span class="dvc-escolher" x-text="selectedNest == '{{ $nest->id }}' ? 'Selecionado' : 'Escolher'"></span>
                                        </button>
                                    @endforeach
                                </div>
                                <select class="d-none" required name="nest" id="nest" x-model="selectedNest">
                                    <option selected disabled hidden value="null">---</option>
                                    @foreach ($nests as $nest)
                                        <option value="{{ $nest->id }}">{{ $nest->name }}</option>
                                    @endforeach
                                </select>

                            <div class="dvc-sub" x-show="selectedNest && selectedNest !== 'null'" x-cloak>
                                <div class="dvc-sub-tit" x-text="dvcEhPronto() ? 'Escolha o seu bot' : 'Escolha como é o seu projeto'"></div>
                                <div class="dvc-bots" :class="dvcEhPronto() ? 'pronto' : ''">
                                    <template x-for="item in dvcItens()" :key="item.k">
                                        <div class="dvc-item">
                                            <div class="dvc-grupo" x-show="item.t" :style="'--g:' + (item.c || '#c084fc')"><i></i><b x-text="item.t"></b><span x-text="item.s"></span></div>
                                            <button type="button" x-show="item.e" class="dvc-bot" :class="item.e && selectedEgg == item.e.id ? 'ativo' : ''"
                                                @click="if (selectedEgg != item.e.id) { selectedEgg = item.e.id; dvcTrocouEgg(); fetchLocations(); }">
                                                <span class="dvc-av" :style="'--h:' + dvcCor(item.e ? item.e.name : '')" x-html="item.e ? dvcAv(item.e.name) : ''"></span>
                                                <span class="dvc-bot-txt">
                                                    <b x-text="item.e ? dvcNome(item.e.name) : ''"></b>
                                                    <em x-show="item.e && dvcTag(item.e.name)" x-text="item.e ? dvcTag(item.e.name) : ''"></em>
                                                    <em class="dvc-por" x-show="item.autor" x-text="'por ' + item.autor"></em>
                                                    <small x-text="item.e ? item.e.description : ''"></small>
                                                </span>
                                                <span class="dvc-marca"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5"/></svg></span>
                                            </button>
                                        </div>
                                    </template>
                                </div>
                                @if (Auth::user()->hasRole('Admin'))
                                    <a class="dvc-admin" x-show="dvcEhPronto()" href="/admin/bots-prontos"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>Dono: adicionar ou tirar Bots Prontos</a>
                                @endif

                                <div class="dvc-envio" x-show="!dvcEhPronto() && selectedEgg && selectedEgg !== 'null' && dvcSoLink()" x-cloak>
                                    <div class="dvc-modos" x-show="false">
                                        <button type="button" :class="dvcModo == 'link' ? 'ativo' : ''" @click="dvcModo = 'link'">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10 13a5 5 0 0 0 7.5.5l3-3a5 5 0 0 0-7-7l-1.7 1.7"/><path d="M14 11a5 5 0 0 0-7.5-.5l-3 3a5 5 0 0 0 7 7l1.7-1.7"/></svg>
                                            <b>Pelo link</b><small>Do GitHub, baixa sozinho</small>
                                        </button>
                                        <button type="button" :class="dvcModo == 'arquivo' ? 'ativo' : ''" @click="dvcModo = 'arquivo'">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 15V3M7 8l5-5 5 5"/><path d="M4 15v4a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-4"/></svg>
                                            <b>Subir arquivo</b><small>O .zip, depois de criar</small>
                                        </button>
                                    </div>
                                    <div class="dvc-linkbox">
                                        <label class="dvc-sub-tit" for="dvcLink">Link do GitHub do seu bot</label>
                                        <div class="dvc-campo dvc-link">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M9 19c-4.3 1.4-4.3-2.5-6-3m12 5v-3.5c0-1 .1-1.4-.5-2 2.8-.3 5.5-1.4 5.5-6a4.6 4.6 0 0 0-1.3-3.2 4.2 4.2 0 0 0-.1-3.2s-1.1-.3-3.5 1.3a12.3 12.3 0 0 0-6.2 0C6.5 2.8 5.4 3.1 5.4 3.1a4.2 4.2 0 0 0-.1 3.2A4.6 4.6 0 0 0 4 9.5c0 4.6 2.7 5.7 5.5 6-.6.6-.6 1.2-.5 2V21"/></svg>
                                            <input id="dvcLink" type="url" inputmode="url" autocomplete="off" class="form-control" x-model.trim="dvcLink" placeholder="https://github.com/voce/meu-bot">
                                            <b class="dvc-ok" x-show="dvcLinkOk()" x-cloak><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5"/></svg></b>
                                        </div>
                                        <small class="dvc-dica" x-show="dvcLink && !dvcLinkOk()" style="color:#fca5a5">O link precisa ser assim: https://github.com/USUARIO/REPOSITORIO</small>
                                        <small class="dvc-dica" x-show="!dvcLink || dvcLinkOk()">Na hora de criar, o bot é baixado desse link e a instalação aparece no <b>Terminal</b>.</small>

                                        <div class="dvc-sub-tit" style="margin-top:12px" x-show="dvcArqVar()">Arquivo que liga o bot <span style="font-weight:600;color:#a993cf">(opcional)</span></div>
                                        <div class="dvc-campo" x-show="dvcArqVar()">
                                            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.9" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><path d="M14 2v6h6"/></svg>
                                            <input type="text" autocomplete="off" class="form-control" x-model.trim="dvcArq" :placeholder="'Ex: ' + dvcArqPadrao() + ' (vazio = automático)'">
                                        </div>

                                        <label class="dvc-check"><input type="checkbox" x-model="dvcAuto"><span></span>Atualizar sozinho quando eu mexer no GitHub</label>
                                        <label class="dvc-check"><input type="checkbox" x-model="dvcPriv"><span></span>Meu repositório é privado</label>
                                        <div class="dvc-priv" x-show="dvcPriv" x-cloak>
                                            <input type="text" autocomplete="off" class="form-control" x-model.trim="dvcUser" placeholder="Seu usuário do GitHub">
                                            <input type="password" autocomplete="new-password" class="form-control" x-model.trim="dvcToken" placeholder="Token do GitHub">
                                            <small class="dvc-dica">O token fica guardado só no seu servidor.</small>
                                        </div>
                                    </div>
                                </div>

                                <div class="dvc-guia" x-show="!dvcEhPronto() && selectedEgg && selectedEgg !== 'null'" x-cloak>
                                    <div class="dvc-guia-tit"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 4h7a3 3 0 0 1 3 3v13a2 2 0 0 0-2-2H2z"/><path d="M22 4h-7a3 3 0 0 0-3 3v13a2 2 0 0 1 2-2h8z"/></svg>Como colocar o seu projeto no ar</div>
                                    <ol>
                                        <template x-for="(passo, i) in dvcGuia()" :key="i">
                                            <li x-html="passo"></li>
                                        </template>
                                    </ol>
                                    <div class="dvc-guia-pe">Travou? Abra um ticket em <b>Suporte</b> que a gente ajuda.</div>
                                </div>

                                <select id="egg" required name="egg" :disabled="eggs.length == 0"
                                    x-model="selectedEgg" @change="fetchLocations();" required="required"
                                    class="d-none">
                                    <option x-text="getEggInputText()" selected disabled hidden value="null">
                                    </option>
                                    <template x-for="egg in eggs" :key="egg.id">
                                        <option x-text="egg.name" :value="egg.id"></option>
                                    </template>
                                </select>
                            </div>

                            </div>

                            <div class="form-group dvc-local" x-show="locations.length > 1 || (fetchedLocations && (!selectedLocation || selectedLocation === 'null'))" x-cloak>
                                <label for="location">Local do servidor</label>
                                @if ($location_description_enabled)
                                    <i x-show="locationDescription != null" data-toggle="popover" data-trigger="click"
                                        x-bind:data-content="locationDescription" class="fas fa-info-circle"></i>
                                @endif
                                <select name="location" required id="location" x-model="selectedLocation"
                                    :disabled="!fetchedLocations" @change="fetchProducts();" class="custom-select">
                                    <option x-text="getLocationInputText()" disabled selected hidden value="null">
                                    </option>
                                    <template x-for="location in locations" :key="location.id">
                                        <option x-text="location.name" :value="location.id">
                                        </option>
                                    </template>
                                </select>
                            </div>
                            <div class="form-group d-none">
                                <label for="billing_priority">
                                    {{ __('Billing Priority') }}
                                    <i data-toggle="popover" data-trigger="hover"
                                        data-content="{{ __('Defines the priority for server billing. If not provided, the value of selected product will be used.') }}"
                                        class="fas fa-info-circle"></i>
                                </label>
                                <select id="billing_priority" style="width:100%" class="custom-select"
                                    name="billing_priority" required autocomplete="off"
                                    @error('billing_priority') is-invalid @enderror>
                                    <option value="" selected>
                                        {{ __('Select') }}
                                    </option>
                                    @foreach (App\Enums\BillingPriority::cases() as $priority)
                                        <option value="{{ $priority->value }}">
                                            {{ $priority->label() }} - {{ $priority->description() }}
                                        </option>
                                    @endforeach
                                </select>
                            </div>

                            <div class="dvc-bloco agora dvc-fim" x-show="products.length > 0" x-cloak>
                                <div class="dvc-tit"><i>3</i>Escolha o plano aqui embaixo</div>
                                <small class="dvc-dica">Toque em <b>Criar</b> no plano que quiser. Depois é só abrir o <b>Painel</b> pra colocar seus arquivos.</small>
                                <div class="dvc-seta"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 4v15M5 12l7 7 7-7"/></svg></div>
                            </div>

                            <template
                                x-if="selectedProduct != null && selectedProduct != '' && locations.length == 0 && !loading">
                                <div class="p-2 m-2 alert alert-danger">
                                    {{ __('There seem to be no nodes available for this specification. Admins have been notified. Please try again later of contact us.') }}
                                </div>
                            </template>
                        </div>
                    </div>
                </div>

                <div class="w-100"></div>
                <div class="col" id="dvcPlanos" x-show="selectedLocation != null" x-data="{
                    billingPeriodTranslations: {
                        'monthly': 'por mês',
                        'half-annually': 'a cada 6 meses',
                        'quarterly': 'a cada 3 meses',
                        'annually': 'por ano',
                        'weekly': 'por semana',
                        'daily': 'por dia',
                        'hourly': 'por hora'
                    }
                }">
                    <div class="mt-3 dvp-lista">
                        <template x-for="(product, pi) in products" :key="product.id">
                            <div class="dvq" :class="{ falta: product.effective_minimum > user.credits }" :style="dvqCor(pi)">
                                <div class="dvq-t1">
                                    <span class="dvq-hx"><svg viewBox="0 0 24 24" fill="none" stroke="#fff" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="7" rx="2"/><rect x="3" y="13" width="18" height="7" rx="2"/><path d="M7 7.5h.01M7 16.5h.01M11 7.5h6M11 16.5h6"/></svg></span>
                                    <div class="dvq-nm"><small x-text="product.description"></small><b x-text="product.name"></b></div>
                                    <div class="dvq-pr"><b x-text="product.display_price"></b><small x-text="'{{ $credits_display_name }}' + ' ' + (billingPeriodTranslations[product.billing_period] || '')"></small></div>
                                </div>
                                <div class="dvq-sp">
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><rect x="6" y="6" width="12" height="12" rx="2"/><rect x="9.5" y="9.5" width="5" height="5" rx="1"/><path d="M9 2v3M15 2v3M9 19v3M15 19v3M2 9h3M2 15h3M19 9h3M19 15h3"/></svg><b x-text="product.cpu == 0 ? 'Ilimit.' : (product.cpu >= 1 ? (+product.cpu.toFixed(1)).toLocaleString('pt-BR') + ' núc.' : Math.round(product.cpu * 100) + '%')"></b><em>CPU</em></span>
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><rect x="2" y="7" width="20" height="10" rx="2"/><path d="M6 11v2M10 11v2M14 11v2M18 11v2M5 17v2M19 17v2"/></svg><b x-text="dvcTam(product.memory)"></b><em>RAM</em></span>
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><rect x="3" y="4" width="18" height="16" rx="3"/><circle cx="12" cy="11" r="3.5"/><path d="M7 17h3"/></svg><b x-text="dvcTam(product.disk)"></b><em>Disco</em></span>
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><ellipse cx="12" cy="5.5" rx="7.5" ry="2.8"/><path d="M4.5 5.5v13c0 1.5 3.4 2.8 7.5 2.8s7.5-1.3 7.5-2.8v-13M4.5 12c0 1.5 3.4 2.8 7.5 2.8s7.5-1.3 7.5-2.8"/></svg><b x-text="product.databases"></b><em>Bancos</em></span>
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"><circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.6 2.6 3.8 5.6 3.8 9s-1.2 6.4-3.8 9c-2.6-2.6-3.8-5.6-3.8-9S9.4 5.6 12 3z"/></svg><b x-text="product.allocations"></b><em>Portas</em></span>
                                    <span><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 12a9 9 0 1 0 3-6.7L3 8"/><path d="M3 3v5h5M12 7v5l3 2"/></svg><b x-text="product.backups"></b><em>Backup</em></span>
                                </div>
                                <div class="dvq-t3">
                                    <div class="dvq-sd">
                                        <div class="dvq-barra"><div :style="'width:' + Math.min(100, product.effective_minimum > 0 ? user.credits / product.effective_minimum * 100 : 100) + '%'"></div></div>
                                        <p>Saldo <span x-text="dvcNum(user.credits)"></span> · <b x-text="product.effective_minimum > user.credits ? 'faltam ' + dvcNum(product.effective_minimum - user.credits) : 'sobram ' + dvcNum(user.credits - product.price)"></b></p>
                                    </div>
                                    <template x-if="product.effective_minimum > user.credits">
                                        @if (env('APP_ENV') == 'local' || $store_enabled)
                                            <a href="{{ route('store.index') }}" class="dvq-bt loja"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="20" r="1.4"/><circle cx="18" cy="20" r="1.4"/><path d="M2 3h3l2.6 12.4a2 2 0 0 0 2 1.6h8.6a2 2 0 0 0 2-1.5L22 8H6"/></svg>Comprar</a>
                                        @else
                                            <span class="dvq-bt off"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/></svg>Sem saldo</span>
                                        @endif
                                    </template>
                                    <template x-if="!(product.effective_minimum > user.credits)">
                                        <button type="button" class="dvq-bt" :class="(product.doesNotFit == true || (product.servers_count >= product.serverlimit && product.serverlimit != 0) || submitClicked) ? 'off' : ''"
                                            :disabled="product.doesNotFit == true || (product.servers_count >= product.serverlimit && product.serverlimit != 0) || submitClicked" @click="setProduct(product.id);">
                                            <svg viewBox="0 0 24 24" fill="currentColor"><path d="M13 2 4 14h7l-1 8 9-12h-7z"/></svg><span x-text="product.doesNotFit == true ? 'Sem espaço' : (product.servers_count >= product.serverlimit && product.serverlimit != 0 ? 'Esgotado' : 'Criar')"></span>
                                        </button>
                                    </template>
                                </div>
                            </div>
                        </template>
                    </div>
                </div>

                <input type="hidden" name="_token" value="{{ csrf_token() }}">
                <input type="hidden" name="product" id="product" x-model="selectedProduct">
                <input type="hidden" name="egg_variables" id="egg_variables">
            </form>
            <!-- END FORM -->

        </div>
    </section>
    <!-- END CONTENT -->


    @php
        $dvCats = class_exists(\App\Http\Controllers\Admin\DvclBotsController::class) ? \App\Http\Controllers\Admin\DvclBotsController::categorias() : [];
        $dvCats = empty($dvCats) ? new \stdClass() : $dvCats;
    @endphp
    <script>
        function dvcTam(mb) { mb = +mb || 0; if (!mb) return 'Ilimitado'; return mb >= 1024 ? (+(mb / 1024).toFixed(1)).toLocaleString('pt-BR') + ' GB' : mb + ' MB'; }
        function dvcNum(v) { return Math.max(0, (+v || 0) / 1000).toLocaleString('pt-BR', { maximumFractionDigits: 0 }); }
        function dvqCor(i) { const c = [['#c2410c', '#fb923c'], ['#64748b', '#e2e8f0'], ['#9333ea', '#e879f9'], ['#ca8a04', '#fde047'], ['#be123c', '#fb7185'], ['#047857', '#34d399']][i % 6]; return '--c:' + c[0] + ';--c2:' + c[1]; }
        function serverApp() {
            return {
                //loading
                loading: false,
                fetchedLocations: false,
                fetchedProducts: false,

                //input fields
                name: null,
                selectedNest: null,
                selectedEgg: null,
                selectedLocation: null,
                selectedProduct: null,
                locationDescription: null,

                //selected objects based on input
                selectedNestObject: {},
                selectedEggObject: {},
                selectedLocationObject: {},
                selectedProductObject: {},

                //values
                user: {!! $user !!},
                nests: {!! $nests !!},
                eggsSave: {!! $eggs !!}, //store back-end eggs
                eggs: [],
                locations: [],
                products: [],

                submitClicked: false,

                dvcEhPronto() {
                    const n = (this.nests.find(n => n.id == this.selectedNest) || {}).name || '';
                    return n.toLowerCase().includes('pronto');
                },
                dvcNome(t) { return String(t || '').replace(/\s*\(.*?\)\s*$/, ''); },
                dvcTag(t) { const m = String(t || '').match(/\(([^)]+)\)\s*$/); return m ? m[1] : ''; },
                dvcInicial(t) { return this.dvcNome(t).replace(/[^\p{L}\p{N}]/gu, '').charAt(0).toUpperCase() || '?'; },
                dvcAv(t) {
                    const n = String(t).toLowerCase(), sv = (d) => '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">' + d + '</svg>';
                    if (this.dvcEhPronto()) return this.dvcInicial(t);
                    if (n.includes('github')) return sv('<path d="M9 19c-4.3 1.4-4.3-2.5-6-3m12 5v-3.5c0-1 .1-1.4-.5-2 2.8-.3 5.5-1.4 5.5-6a4.6 4.6 0 0 0-1.3-3.2 4.2 4.2 0 0 0-.1-3.2s-1.1-.3-3.5 1.3a12.3 12.3 0 0 0-6.2 0C6.5 2.8 5.4 3.1 5.4 3.1a4.2 4.2 0 0 0-.1 3.2A4.6 4.6 0 0 0 4 9.5c0 4.6 2.7 5.7 5.5 6-.6.6-.6 1.2-.5 2V21"/>');
                    if (n.includes('python')) return sv('<path d="M12 3c-4 0-4 1.7-4 3v2h4.5v1H6c-2 0-3 1.5-3 4s1 4 3 4h2v-2.5c0-1.4 1-2.5 2.5-2.5h4c1.4 0 2.5-1 2.5-2.5V6c0-1.6-1.6-3-5.5-3Z"/><path d="M12 21c4 0 4-1.7 4-3v-2h-4.5v-1H18c2 0 3-1.5 3-4"/><path d="M10 6h.01M14 18h.01"/>');
                    if (n.includes('telegram')) return sv('<path d="M22 3 2 10.5l7.5 3L12.5 21 22 3Z"/><path d="m9.5 13.5 5.5-5.5"/>');
                    if (n.includes('discord')) return sv('<path d="M8 17c-2.5-.5-4-1.5-5-2.5 0-4 1-8 3.5-10.5C8 3.5 9 3 10 3l.5 1.5h3L14 3c1 0 2 .5 3.5 1C20 6.5 21 10.5 21 14.5c-1 1-2.5 2-5 2.5l-1-2"/><path d="M9 15c2 .8 4 .8 6 0"/><circle cx="9" cy="11" r="1"/><circle cx="15" cy="11" r="1"/>');
                    if (n.includes('site') || n.includes('html')) return sv('<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c3.2 3.6 3.2 14.4 0 18M12 3c-3.2 3.6-3.2 14.4 0 18"/>');
                    return sv('<path d="m8 8-5 4 5 4M16 8l5 4-5 4M14 5l-4 14"/>');
                },
                dvcCor(t) { let h = 0; for (const c of String(t)) h = (h * 31 + c.charCodeAt(0)) % 360; return 250 + (h % 80); },
                dvcGuia() {
                    const e = (this.eggs.find(x => x.id == this.selectedEgg) || {}).name || '';
                    const n = e.toLowerCase();
                    const fim = 'Volte no <b>Terminal</b> e toque em <b>Ligar</b>. Pronto, está no ar 24h.';
                    const abrir = 'Depois de criar, vá em <b>Servidores</b> e toque em <b>Painel</b>.';
                    if (this.dvcSoLink()) return [
                        'Cole o <b>link do GitHub</b> do seu bot ali em cima.',
                        'Escolha o plano abaixo e toque em <b>Criar</b>. O bot é baixado do link sozinho.',
                        abrir + ' No <b>Terminal</b> você acompanha a instalação.',
                        'Quando terminar, toque em <b>Ligar</b>. Pronto, está no ar 24h.'
                    ];
                    const py = n.includes('python');
                    const site = n.includes('site') || n.includes('html');
                    const prin = py ? 'main.py' : (site ? 'index.html' : 'index.js');
                    return [
                        'Escolha o plano abaixo e toque em <b>Criar</b>.',
                        abrir + ' Entre em <b>Arquivos</b>.',
                        'Toque em <b>Upload</b> e envie o <b>.zip</b> do projeto. Depois toque nos 3 pontinhos do zip e em <b>Unarchive</b> (descompactar).',
                        py ? 'Confira se tem o <b>main.py</b> e o <b>requirements.txt</b> (a lista de pacotes).'
                           : (site ? 'O arquivo da página inicial precisa se chamar <b>index.html</b>.'
                                   : 'Em <b>Configurar</b>, coloque o nome do arquivo que liga o bot (ex: <b>' + prin + '</b>).'),
                        fim
                    ];
                },
                dvcCats: @json($dvCats),
                dvcModo: 'link', dvcLink: '', dvcArq: '', dvcAuto: true, dvcPriv: false, dvcUser: '', dvcToken: '',
                dvcItens() {
                    if (!this.dvcEhPronto()) return this.eggs.map(e => ({ k: 'e' + e.id, e }));
                    const cat = (e) => ((this.dvcCats[e.id] || {}).categoria === 'parceiros' ? 'parceiros' : 'meus');
                    const meus = this.eggs.filter(e => cat(e) === 'meus'), parc = this.eggs.filter(e => cat(e) === 'parceiros');
                    const out = [];
                    if (meus.length) {
                        if (parc.length) out.push({ k: 'tm', t: 'Bots do DOCTOR VALEYARD', s: meus.length + (meus.length == 1 ? ' bot' : ' bots'), c: '#c084fc' });
                        meus.forEach(e => out.push({ k: 'e' + e.id, e }));
                    }
                    if (parc.length) {
                        out.push({ k: 'tp', t: 'Bots de parceiros', s: parc.length + (parc.length == 1 ? ' bot' : ' bots'), c: '#38bdf8' });
                        parc.forEach(e => out.push({ k: 'e' + e.id, e, autor: (this.dvcCats[e.id] || {}).autor || '' }));
                    }
                    return out;
                },
                dvcEggAtual() { return this.eggs.find(x => x.id == this.selectedEgg) || {}; },
                dvcVar(nome) { return (this.dvcEggAtual().environment || []).find(v => v.env_variable === nome); },
                dvcTemVar(nome) { return !!this.dvcVar(nome); },
                dvcSoLink() {
                    const v = this.dvcVar('GIT_ADDRESS');
                    return !!v && ((v.rules || '').includes('required') || /github/i.test(this.dvcEggAtual().name || ''));
                },
                dvcArqVar() { return this.dvcVar('BOT_JS_FILE') ? 'BOT_JS_FILE' : (this.dvcVar('PY_FILE') ? 'PY_FILE' : null); },
                dvcArqPadrao() { const v = this.dvcVar(this.dvcArqVar() || ''); return (v && v.default_value) || (this.dvcArqVar() === 'PY_FILE' ? 'main.py' : 'index.js'); },
                dvcLinkOk() { return /^https:\/\/github\.com\/[\w.-]+\/[\w.-]+\/?$/i.test(this.dvcLink || ''); },
                dvcTrocouEgg() { this.dvcModo = 'link'; },
                dvcUsandoLink() { return !this.dvcEhPronto() && this.dvcSoLink(); },
                dvcVariaveis() {
                    if (!this.dvcUsandoLink()) return {};
                    const v = { GIT_ADDRESS: this.dvcLink.replace(/\/$/, '').replace(/\.git$/, '') };
                    if (this.dvcTemVar('AUTO_UPDATE')) v.AUTO_UPDATE = this.dvcAuto ? '1' : '0';
                    if (this.dvcPriv && this.dvcUser && this.dvcToken) { v.USERNAME = this.dvcUser; v.ACCESS_TOKEN = this.dvcToken; }
                    if (this.dvcArq && this.dvcArqVar()) v[this.dvcArqVar()] = this.dvcArq;
                    return v;
                },
                dvcPasso() {
                    if (!this.name || !String(this.name).trim()) return 1;
                    if (!this.selectedEgg || this.selectedEgg === 'null') return 2;
                    return 3;
                },


                /**
                 * @description set available eggs based on the selected nest
                 * @note called whenever a nest is selected
                 * @see selectedNest
                 */
                async setEggs() {
                    this.fetchedLocations = false;
                    this.fetchedProducts = false;
                    this.locations = [];
                    this.products = [];
                    this.selectedEgg = 'null';
                    this.selectedLocation = 'null';
                    this.selectedProduct = null;
                    this.locationDescription = 'null';

                    this.eggs = this.eggsSave.filter(egg => egg.nest_id == this.selectedNest)

                    //automatically select the first entry if there is only 1
                    if (this.eggs.length === 1) {
                        this.selectedEgg = this.eggs[0].id;
                        await this.fetchLocations();
                        return;
                    }

                    this.updateSelectedObjects()
                },

                setProduct(productId) {
                    if (!productId) return
                    if (!this.name || !String(this.name).trim()) {
                        const n = document.getElementById('name'), c = n.closest('.dvc-campo');
                        n.scrollIntoView({ behavior: 'smooth', block: 'center' });
                        n.focus();
                        c.classList.remove('treme'); void c.offsetWidth; c.classList.add('treme');
                        return;
                    }

                    if (this.dvcUsandoLink() && !this.dvcLinkOk()) {
                        const l = document.getElementById('dvcLink'), c = l.closest('.dvc-campo');
                        l.scrollIntoView({ behavior: 'smooth', block: 'center' });
                        l.focus();
                        c.classList.remove('treme'); void c.offsetWidth; c.classList.add('treme');
                        return;
                    }

                    this.selectedProduct = productId;
                    this.updateSelectedObjects();

                    const dvcVars = this.dvcVariaveis();
                    document.getElementById('egg_variables').value = Object.keys(dvcVars).length ? JSON.stringify(dvcVars) : '';
                    let hasEmptyRequiredVariables = this.hasEmptyRequiredVariables(this.selectedEggObject.environment)
                        .filter(v => !dvcVars[v.env_variable]);

                    if (hasEmptyRequiredVariables.length > 0) {
                        this.dispatchModal(hasEmptyRequiredVariables);
                    } else {
                        document.getElementById('product').value = productId;
                        document.getElementById('serverForm').submit();
                    }
                },

                /**
                 * @description fetch all available locations based on the selected egg
                 * @note called whenever a server configuration is selected
                 * @see selectedEg
                 */
                async fetchLocations() {
                    this.loading = true;
                    this.fetchedLocations = false;
                    this.fetchedProducts = false;
                    this.locations = [];
                    this.products = [];
                    this.selectedLocation = 'null';
                    this.selectedProduct = 'null';
                    this.locationDescription = null;

                    let response = await axios.get(`{{ route('products.locations.egg') }}/${this.selectedEgg}`)
                        .catch(console.error)

                    this.fetchedLocations = true;
                    this.locations = response.data

                    //automatically select the first entry if there is only 1
                    if (this.locations.length === 1 && this.locations[0]?.nodes?.length === 1) {
                        this.selectedLocation = this.locations[0]?.id;

                        await this.fetchProducts();
                        return;
                    }

                    this.loading = false;
                    this.updateSelectedObjects()
                },

                /**
                 * @description fetch all available products based on the selected node
                 * @note called whenever a node is selected
                 * @see selectedLocation
                 */
                async fetchProducts() {
                    this.loading = true;
                    this.fetchedProducts = false;
                    this.products = [];
                    this.selectedProduct = null;

                    let response = await axios.get(
                            `{{ route('products.products.location') }}/${this.selectedEgg}/${this.selectedLocation}`)
                        .catch(console.error)

                    this.fetchedProducts = true;

                    // TODO: Sortable by user chosen property (cpu, ram, disk...)
                    this.products = response.data.sort((p1, p2) => parseInt(p1.price, 10) > parseInt(p2.price, 10) &&
                        1 || -1)

                    //divide cpu by 100 for each product
                    this.products.forEach(product => {
                        product.cpu = product.cpu / 100;
                        // Determine effective minimum credits: fallback to price when stored value
                        // is missing or less than price. legacy -1 rows are covered by the comparison.
                        let minVal = parseFloat(product.minimum_credits);
                        product.effective_minimum = (product.minimum_credits === null || minVal < parseFloat(
                                product.price)) ?
                            parseFloat(product.price) :
                            minVal;
                    })

                    this.locationDescription = this.locations.find(location => location.id == this.selectedLocation)
                        .description ?? null;
                    this.loading = false;
                    if (this.products.length) {
                        setTimeout(() => document.getElementById('dvcPlanos')?.scrollIntoView({ behavior: 'smooth', block: 'start' }), 250);
                    }
                    this.updateSelectedObjects()
                },


                /**
                 * @description map selected id's to selected objects
                 * @note being used in the server info box
                 */
                updateSelectedObjects() {
                    this.selectedNestObject = this.nests.find(nest => nest.id == this.selectedNest) ?? {}
                    this.selectedEggObject = this.eggs.find(egg => egg.id == this.selectedEgg) ?? {}

                    this.selectedLocationObject = {};
                    this.locations.forEach(location => {
                        if (!this.selectedLocationObject?.id) {
                            this.selectedLocationObject = location.nodes.find(node => node.id == this
                                .selectedLocation) ?? {};
                        }
                    })

                    this.selectedProductObject = this.products.find(product => product.id == this.selectedProduct) ?? {}
                },

                /**
                 * @description check if all options are selected
                 * @return {boolean}
                 */
                isFormValid() {
                    if (Object.keys(this.selectedNestObject).length === 0) return false;
                    if (Object.keys(this.selectedEggObject).length === 0) return false;
                    if (Object.keys(this.selectedLocationObject).length === 0) return false;
                    if (Object.keys(this.selectedProductObject).length === 0) return false;
                    return !!this.name;
                },

                hasEmptyRequiredVariables(environment) {
                    if (!environment) return [];

                    return environment.filter((variable) => {
                        const hasRequiredRule = variable.rules?.includes("required");
                        const isDefaultNull = !variable.default_value;

                        return hasRequiredRule && isDefaultNull;
                    });
                },

                getLocationInputText() {
                    if (this.fetchedLocations) {
                        if (this.locations.length > 0) {
                            return '{{ __('Please select a location ...') }}';
                        }
                        return '{{ __('No location found matching current configuration') }}'
                    }
                    return '{{ __('---') }}';
                },

                getProductInputText() {
                    if (this.fetchedProducts) {
                        if (this.products.length > 0) {
                            return '{{ __('Please select a resource ...') }}';
                        }
                        return '{{ __('No resources found matching current configuration') }}'
                    }
                    return '{{ __('---') }}';
                },

                getEggInputText() {
                    if (this.selectedNest) {
                        return '{{ __('Please select a configuration ...') }}';
                    }
                    return '{{ __('---') }}';
                },

                getProductOptionText(product) {
                    let text = product.name + ' (' + product.description + ')';

                    // Use effective_minimum for credit checks (minimum_credits is per-product; null uses price)
                    if (product.effective_minimum > this.user.credits) {
                        return '{{ __('Not enough credits!') }} | ' + text;
                    }

                    return text;
                },

                dispatchModal(variables) {
                    const html = variables.map(variable => {
                        const control = variable.rules.includes('in:') ?
                            (() => {
                                const inValues = variable.rules.match(/in:([^|]+)/)[1].split(',');
                                return `
                                    <select name="${variable.env_variable}" id="${variable.env_variable}" required="required" class="custom-select">
                                        ${inValues.map(value => `<option value="${value}">${value}</option>`).join('')}
                                    </select>
                                `;
                            })() :
                            `<input id="${variable.env_variable}" name="${variable.env_variable}" type="text" required="required" class="form-control">`;

                        return `
                            <div class="text-left form-group">
                                <div class="d-flex justify-content-between">
                                    <label for="${variable.env_variable}">${variable.name}</label>
                                    ${variable.description ? `
                                            <span>
                                                <i data-toggle="tooltip" data-placement="top" title="${variable.description}" class="fas fa-info-circle"></i>
                                            </span>
                                        ` : ''}
                                </div>
                                ${control}
                                <div id="${variable.env_variable}-error" class="mt-1"></div>
                            </div>
                        `;
                    }).join('');

                    Swal.fire({
                        title: 'Falta preencher',
                        html: html,
                        confirmButtonText: 'Continuar',
                        showCancelButton: true,
                        cancelButtonText: 'Voltar',
                        showLoaderOnConfirm: true,
                        preConfirm: async () => {
                            const filledVariables = variables.map(variable => {
                                const value = document.getElementById(variable.env_variable).value;
                                return {
                                    ...variable,
                                    filled_value: value
                                };
                            });

                            const response = await fetch(
                            '{{ route('servers.validateDeploymentVariables') }}', {
                                method: 'POST',
                                headers: {
                                    'Content-Type': 'application/json',
                                    'X-CSRF-TOKEN': '{{ csrf_token() }}'
                                },
                                body: JSON.stringify({
                                    variables: filledVariables
                                })
                            })

                            if (!response.ok) {
                                const errorData = await response.json();

                                variables.forEach(variable => {
                                    const errorContainer = document.getElementById(
                                        `${variable.env_variable}-error`);
                                    if (errorContainer) {
                                        errorContainer.innerHTML = '';
                                    }
                                });

                                if (errorData.errors) {
                                    Object.entries(errorData.errors).forEach(([key, messages]) => {
                                        const errorContainer = document.getElementById(`${key}-error`);
                                        if (errorContainer) {
                                            errorContainer.innerHTML = messages.map(message => `
                                        <small class="text-danger">${message}</small>
                                    `).join('');
                                        }
                                    });
                                }

                                return false;
                            }

                            return response.json();
                        },
                        didOpen: () => {
                            $('[data-toggle="tooltip"]').tooltip();
                        },
                    }).then((result) => {
                        if (result.isConfirmed && result.value.success) {
                            let variables = result.value.variables.reduce((acc, variable) => {
                                acc[variable.env_variable] = variable.filled_value;
                                return acc;
                            }, {});

                            document.getElementById('egg_variables').value = JSON.stringify({ ...this.dvcVariaveis(), ...variables });
                            document.getElementById('serverForm').submit();
                        }
                    });
                }
            }
        }
    </script>
@endsection
FIMDVCL
mkdir -p "$(dirname "$L/themes/DVCL/views/admin/vouchers/index.blade.php")"
cat > "$L/themes/DVCL/views/admin/vouchers/index.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
@php
    $dvValores = [1000, 1500, 2000, 2500, 3000, 3500, 4000, 4500, 5000];
    $dvPlanos = \Illuminate\Support\Facades\DB::table('products')->where('disabled', 0)->orderBy('price')->get(['name', 'price']);
    $dvPaga = function ($v) use ($dvPlanos) {
        $p = $dvPlanos->filter(fn ($x) => ((int) $x->price) / 1000 <= $v)->last();
        return $p ? $p->name : null;
    };
    $dvVales = \App\Models\Voucher::query()->latest()->limit(60)->get();
    $dvNovo = request('novo');
    $dvNovoOk = $dvNovo && $dvVales->firstWhere('code', $dvNovo);
    $dvLoja = route('store.index');
    $dvFmt = fn ($n) => number_format($n, 0, ',', '.');
@endphp
<style>
    .dvv { --l: #e9d5ff; --l2: #b9a6dd; }
    .dvv *, .dvv-toast { box-sizing: border-box; }
    .dvv-it { min-width: 0; }
    .dvv-card { border-radius: 20px; padding: 16px; margin-bottom: 14px; background: rgba(14, 6, 28, .82); border: 1px solid rgba(192, 132, 252, .28); box-shadow: 0 10px 30px rgba(0, 0, 0, .35); }
    .dvv-topo { display: flex; align-items: center; gap: 12px; margin-bottom: 14px; }
    .dvv-topo-ico { flex: none; width: 44px; height: 44px; border-radius: 13px; display: grid; place-items: center; color: #fff;
        background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 6px 18px rgba(168, 85, 247, .45); }
    .dvv-topo-ico svg, .dvv svg { width: 22px; height: 22px; }
    .dvv-topo h2 { margin: 0; font-size: 1.15rem; font-weight: 900; color: #fff; }
    .dvv-topo p { margin: 2px 0 0; font-size: .78rem; color: var(--l2); }
    .dvv-rot { display: flex; align-items: center; gap: 8px; margin: 2px 0 9px; font-size: .86rem; font-weight: 900; color: #fff; }
    .dvv-rot i { font-style: normal; flex: none; width: 22px; height: 22px; border-radius: 7px; display: grid; place-items: center; font-size: .72rem;
        background: linear-gradient(135deg, #a855f7, #e879f9); color: #fff; }

    .dvv-chips { display: flex; flex-wrap: wrap; gap: 6px; margin-bottom: 14px; }
    .dvv-chip { padding: 7px 11px; border-radius: 99px; font-size: .78rem; font-weight: 800; cursor: pointer; color: var(--l);
        background: rgba(168, 85, 247, .1); border: 1.5px solid rgba(192, 132, 252, .3); transition: .2s; }
    .dvv-chip.on { color: #fff; border-color: #e879f9; background: linear-gradient(90deg, rgba(124, 58, 237, .7), rgba(192, 38, 211, .45)); box-shadow: 0 0 12px rgba(232, 121, 249, .35); }

    .dvv-valores { display: grid; grid-template-columns: repeat(3, 1fr); gap: 9px; }
    @media (min-width: 768px) { .dvv-valores { grid-template-columns: repeat(5, 1fr); } }
    .dvv-val { position: relative; display: flex; flex-direction: column; align-items: center; gap: 3px; padding: 13px 6px 11px; border-radius: 15px; cursor: pointer;
        color: #fff; font: inherit; background: rgba(20, 8, 40, .8); border: 1.5px solid rgba(192, 132, 252, .25); transition: transform .15s, border-color .2s, box-shadow .2s; }
    .dvv-val:hover { border-color: #e879f9; box-shadow: 0 6px 20px rgba(168, 85, 247, .35); }
    .dvv-val:active { transform: scale(.96); }
    .dvv-val:disabled { opacity: .5; }
    .dvv-val .m { width: 30px; height: 30px; border-radius: 50%; display: grid; place-items: center; color: #422006;
        background: radial-gradient(circle at 35% 30%, #fef08a, #facc15 55%, #ca8a04); box-shadow: 0 0 12px rgba(250, 204, 21, .45); }
    .dvv-val .m svg { width: 16px; height: 16px; }
    .dvv-val b { font-size: 1.05rem; font-weight: 900; line-height: 1.1; }
    .dvv-val small { font-size: .62rem; font-weight: 800; letter-spacing: .5px; color: var(--l2); text-transform: uppercase; }
    .dvv-val em { margin-top: 3px; font-style: normal; font-size: .62rem; font-weight: 800; padding: 2px 7px; border-radius: 99px;
        color: #86efac; background: rgba(34, 197, 94, .12); border: 1px solid rgba(34, 197, 94, .3); white-space: nowrap; max-width: 100%; overflow: hidden; text-overflow: ellipsis; }
    .dvv-val.gerando::after { content: ""; position: absolute; inset: 0; border-radius: 14px; background: rgba(5, 2, 12, .6) url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23e879f9' stroke-width='3' stroke-linecap='round'%3E%3Cpath d='M12 3a9 9 0 1 0 9 9'%3E%3CanimateTransform attributeName='transform' type='rotate' from='0 12 12' to='360 12 12' dur='.8s' repeatCount='indefinite'/%3E%3C/path%3E%3C/svg%3E") center / 26px no-repeat; }

    .dvv-novo { margin-bottom: 14px; padding: 16px; border-radius: 18px; text-align: center; border: 1.5px solid rgba(74, 222, 128, .55);
        background: radial-gradient(ellipse 80% 100% at 50% 0%, rgba(34, 197, 94, .18), transparent 70%), rgba(6, 20, 12, .85); animation: dvvSurge .5s ease; }
    @keyframes dvvSurge { from { transform: scale(.95); opacity: 0; } }
    .dvv-novo small { display: block; font-size: .72rem; font-weight: 900; letter-spacing: 2px; color: #86efac; }
    .dvv-novo .cod { display: inline-block; margin: 8px 0 4px; padding: 10px 18px; border-radius: 12px; font: 900 1.35rem/1 ui-monospace, Menlo, Consolas, monospace; letter-spacing: 2px;
        color: #fff; background: rgba(0, 0, 0, .45); border: 1.5px dashed rgba(74, 222, 128, .6); }
    .dvv-novo p { margin: 4px 0 12px; font-size: .8rem; color: #bbf7d0; }

    .dvv-bts { display: flex; flex-wrap: wrap; justify-content: center; gap: 7px; }
    .dvv-bt { display: inline-flex; align-items: center; gap: 6px; padding: 8px 12px; border-radius: 11px; font-size: .75rem; font-weight: 800; cursor: pointer;
        color: #fff !important; border: 1px solid rgba(255, 255, 255, .15); background: rgba(168, 85, 247, .25); text-decoration: none !important; }
    .dvv-bt svg { width: 15px; height: 15px; }
    .dvv-bt.v { background: linear-gradient(135deg, #22c55e, #15803d); }
    .dvv-bt.z { background: linear-gradient(135deg, #25d366, #128c7e); }
    .dvv-bt.x { background: rgba(239, 68, 68, .2); border-color: rgba(248, 113, 113, .4); color: #fecaca !important; }

    .dvv-lista { display: grid; gap: 9px; }
    @media (min-width: 992px) { .dvv-lista { grid-template-columns: repeat(2, 1fr); } }
    .dvv-it { display: flex; align-items: center; gap: 11px; padding: 11px; border-radius: 15px; background: rgba(20, 8, 40, .75); border: 1px solid rgba(192, 132, 252, .2); }
    .dvv-it.usado { opacity: .62; }
    .dvv-it .m { flex: none; width: 42px; height: 42px; border-radius: 12px; display: grid; place-items: center; color: #422006; font-weight: 900; font-size: .72rem;
        background: radial-gradient(circle at 35% 30%, #fef08a, #facc15 55%, #ca8a04); }
    .dvv-it.usado .m { background: rgba(148, 163, 184, .25); color: #cbd5e1; }
    .dvv-it-txt { flex: 1; min-width: 0; }
    .dvv-it-txt code { display: block; overflow: hidden; text-overflow: ellipsis; white-space: nowrap; font: 900 .88rem ui-monospace, Menlo, Consolas, monospace; letter-spacing: 1px; color: #fff; background: none; padding: 0; }
    .dvv-it-txt span { display: block; font-size: .7rem; color: var(--l2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvv-st { display: inline-block; margin-right: 4px; padding: 1px 7px; border-radius: 99px; font-size: .6rem; font-weight: 900; letter-spacing: .5px; vertical-align: 1px; }
    .dvv-st.ok { color: #86efac; background: rgba(34, 197, 94, .14); border: 1px solid rgba(34, 197, 94, .35); }
    .dvv-st.us { color: #cbd5e1; background: rgba(148, 163, 184, .14); border: 1px solid rgba(148, 163, 184, .3); }
    .dvv-st.ex { color: #fca5a5; background: rgba(239, 68, 68, .12); border: 1px solid rgba(239, 68, 68, .3); }
    .dvv-it-bts { display: flex; gap: 5px; }
    .dvv-it-bts { flex: none; }
    .dvv-it-bts .dvv-bt { padding: 7px; border-radius: 10px; }
    .dvv-it-bts .dvv-bt svg { width: 14px; height: 14px; }
    .dvv-lista > * { width: 100%; max-width: 100%; }
    .dvv-vazio { padding: 22px 10px; text-align: center; font-size: .82rem; color: var(--l2); border: 1.5px dashed rgba(192, 132, 252, .25); border-radius: 15px; }
    .dvv-mais { display: block; margin-top: 12px; text-align: center; font-size: .75rem; color: var(--l2) !important; }
    .dvv-toast { position: fixed; left: 50%; bottom: 24px; z-index: 9999; transform: translate(-50%, 20px); opacity: 0; pointer-events: none; padding: 10px 16px; border-radius: 12px;
        font-size: .82rem; font-weight: 800; color: #fff; background: #16a34a; box-shadow: 0 10px 30px rgba(0, 0, 0, .5); transition: .25s; }
    .dvv-toast.on { opacity: 1; transform: translate(-50%, 0); }
</style>

<section class="content-header">
    <div class="container-fluid">
        <div class="mb-2 row">
            <div class="col-sm-6"><h1>Vales</h1></div>
            <div class="col-sm-6">
                <ol class="breadcrumb float-sm-right">
                    <li class="breadcrumb-item"><a href="{{ route('home') }}">Painel</a></li>
                    <li class="breadcrumb-item"><a class="text-muted" href="{{ route('admin.vouchers.index') }}">Vales</a></li>
                </ol>
            </div>
        </div>
    </div>
</section>

<section class="content dvv">
    <div class="container-fluid">

        @if ($dvNovo)
            @if ($dvNovoOk)
                <div class="dvv-novo">
                    <small>CÓDIGO CRIADO</small>
                    <div class="cod">{{ $dvNovoOk->code }}</div>
                    <p>Vale <b>{{ $dvFmt($dvNovoOk->getRawOriginal('credits') / 1000) }} DVCLcoins</b> • {{ $dvNovoOk->uses == 1 ? '1 pessoa' : $dvNovoOk->uses . ' pessoas' }}{{ $dvNovoOk->expires_at ? ' • vence ' . $dvNovoOk->expires_at->format('d/m/Y') : '' }}</p>
                    <div class="dvv-bts">
                        <a class="dvv-bt v" onclick="dvvCopiar('{{ $dvNovoOk->code }}', 'Código copiado')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="12" height="12" rx="2"/><path d="M5 15H4a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v1"/></svg>Copiar código</a>
                        <a class="dvv-bt" onclick="dvvCopiar('{{ $dvLoja }}?voucher={{ $dvNovoOk->code }}', 'Link copiado')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M10 13a5 5 0 0 0 7.5.5l3-3a5 5 0 0 0-7-7l-1.7 1.7"/><path d="M14 11a5 5 0 0 0-7.5-.5l-3 3a5 5 0 0 0 7 7l1.7-1.7"/></svg>Copiar link</a>
                        <a class="dvv-bt z" target="_blank" href="https://wa.me/?text={{ rawurlencode('Ganhe ' . $dvFmt($dvNovoOk->getRawOriginal('credits') / 1000) . ' DVCLcoins na DVCLhost! Use o código ' . $dvNovoOk->code . ' ou toque no link: ' . $dvLoja . '?voucher=' . $dvNovoOk->code) }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 21l1.7-5A9 9 0 1 1 8 19.3z"/><path d="M9 9.5c.5 2.5 2.5 4.5 5 5l1.2-1.2 2 1-.5 1.7c-4 .3-8.5-4.2-8.2-8.2l1.7-.5 1 2z"/></svg>Mandar no WhatsApp</a>
                    </div>
                </div>
            @else
                <div class="dvv-novo" style="border-color: rgba(248,113,113,.6); background: rgba(40,8,8,.85)">
                    <small style="color:#fca5a5">NÃO DEU CERTO</small>
                    <p style="color:#fecaca; margin:8px 0 0">O código não foi criado. Tente de novo.</p>
                </div>
            @endif
        @endif

        <div class="dvv-card">
            <div class="dvv-topo">
                <div class="dvv-topo-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 7h18v3a2 2 0 0 0 0 4v3H3v-3a2 2 0 0 0 0-4z"/><path d="M14 7v2M14 11v2M14 15v2"/></svg></div>
                <div>
                    <h2>Criar código de resgate</h2>
                    <p>Toque no valor e o código sai na hora, pronto pra mandar.</p>
                </div>
            </div>

            <div class="dvv-rot"><i>1</i>Quantas pessoas podem usar</div>
            <div class="dvv-chips" data-grupo="usos">
                <span class="dvv-chip on" data-v="1">1 pessoa</span>
                <span class="dvv-chip" data-v="5">5 pessoas</span>
                <span class="dvv-chip" data-v="10">10 pessoas</span>
                <span class="dvv-chip" data-v="50">50 pessoas</span>
            </div>

            <div class="dvv-rot"><i>2</i>Validade</div>
            <div class="dvv-chips" data-grupo="validade">
                <span class="dvv-chip on" data-v="0">Sem validade</span>
                <span class="dvv-chip" data-v="1">24 horas</span>
                <span class="dvv-chip" data-v="7">7 dias</span>
                <span class="dvv-chip" data-v="30">30 dias</span>
            </div>

            <div class="dvv-rot"><i>3</i>Toque no valor pra gerar</div>
            <div class="dvv-valores">
                @foreach ($dvValores as $v)
                    <button type="button" class="dvv-val" onclick="dvvGerar({{ $v }}, this)">
                        <span class="m"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><path d="M12 7v10M9.5 9.5h4a1.5 1.5 0 0 1 0 3h-3a1.5 1.5 0 0 0 0 3h4"/></svg></span>
                        <b>{{ $dvFmt($v) }}</b>
                        <small>DVCLcoins</small>
                        @if ($dvPaga($v))<em>Paga o {{ $dvPaga($v) }}</em>@endif
                    </button>
                @endforeach
            </div>
        </div>

        <div class="dvv-card">
            <div class="dvv-topo" style="margin-bottom:12px">
                <div class="dvv-topo-ico" style="background:linear-gradient(135deg,#0ea5e9,#6366f1)"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 6h13M8 12h13M8 18h13M3 6h.01M3 12h.01M3 18h.01"/></svg></div>
                <div>
                    <h2>Seus códigos</h2>
                    <p>{{ $dvVales->count() }} {{ $dvVales->count() == 1 ? 'código' : 'códigos' }} • os mais novos primeiro</p>
                </div>
            </div>

            @if ($dvVales->isEmpty())
                <div class="dvv-vazio">Nenhum código ainda. Toque num valor ali em cima pra criar o primeiro.</div>
            @else
                <div class="dvv-lista">
                    @foreach ($dvVales as $vale)
                        @php
                            $usados = $vale->used;
                            $vencido = $vale->expires_at && $vale->expires_at->isPast();
                            $acabou = $usados >= $vale->uses;
                            $valor = $vale->getRawOriginal('credits') / 1000;
                        @endphp
                        <div class="dvv-it {{ $acabou || $vencido ? 'usado' : '' }}">
                            <div class="m">{{ $valor >= 1000 ? rtrim(rtrim(number_format($valor / 1000, 1, ',', ''), '0'), ',') . 'mil' : $dvFmt($valor) }}</div>
                            <div class="dvv-it-txt">
                                <code>{{ $vale->code }}</code>
                                <span>
                                    @if ($vencido)<b class="dvv-st ex">VENCIDO</b>
                                    @elseif ($acabou)<b class="dvv-st us">{{ $vale->uses == 1 ? 'RESGATADO' : 'ESGOTADO' }}</b>
                                    @else<b class="dvv-st ok">DISPONÍVEL</b>@endif
                                    {{ $usados }}/{{ $vale->uses }} {{ $vale->uses == 1 ? 'uso' : 'usos' }}{{ $vale->expires_at && !$vencido ? ' • vence ' . $vale->expires_at->format('d/m') : '' }}{{ $vale->memo && $vale->memo !== 'Gerado no painel' ? ' • ' . $vale->memo : '' }}
                                </span>
                            </div>
                            <div class="dvv-it-bts">
                                @if (!$acabou && !$vencido)
                                    <a class="dvv-bt" title="Copiar link" onclick="dvvCopiar('{{ $dvLoja }}?voucher={{ $vale->code }}', 'Link copiado')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="9" y="9" width="12" height="12" rx="2"/><path d="M5 15H4a1 1 0 0 1-1-1V4a1 1 0 0 1 1-1h10a1 1 0 0 1 1 1v1"/></svg></a>
                                @endif
                                <a class="dvv-bt" title="Quem usou" href="{{ route('admin.vouchers.users', $vale->id) }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="9" cy="7" r="4"/><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/></svg></a>
                                <form method="post" action="{{ route('admin.vouchers.destroy', $vale->id) }}" onsubmit="return dvvApagar(this, '{{ $vale->code }}')">
                                    @csrf
                                    @method('DELETE')
                                    <button class="dvv-bt x" title="Apagar"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 6h18M8 6V4h8v2M6 6l1 14h10l1-14"/></svg></button>
                                </form>
                            </div>
                        </div>
                    @endforeach
                </div>
            @endif
            <a class="dvv-mais" href="{{ route('admin.vouchers.create') }}">Criar com código e valor personalizados</a>
        </div>
    </div>
</section>

<div class="dvv-toast" id="dvvToast"></div>

<script>
    document.querySelectorAll('.dvv-chips').forEach(g => g.addEventListener('click', e => {
        const c = e.target.closest('.dvv-chip'); if (!c) return;
        g.querySelectorAll('.dvv-chip').forEach(x => x.classList.toggle('on', x === c));
    }));
    const dvvEscolha = (g) => document.querySelector(`.dvv-chips[data-grupo="${g}"] .dvv-chip.on`).dataset.v;
    const dvvToast = (t, erro) => { const el = document.getElementById('dvvToast'); el.textContent = t; el.style.background = erro ? '#dc2626' : '#16a34a'; el.classList.add('on'); clearTimeout(el._t); el._t = setTimeout(() => el.classList.remove('on'), 1800); };
    const dvvCopiar = (t, msg) => {
        const ok = () => dvvToast(msg);
        if (navigator.clipboard && window.isSecureContext) return navigator.clipboard.writeText(t).then(ok).catch(() => dvvCopiarVelho(t, ok));
        dvvCopiarVelho(t, ok);
    };
    const dvvCopiarVelho = (t, ok) => { const a = document.createElement('textarea'); a.value = t; document.body.appendChild(a); a.select(); try { document.execCommand('copy'); ok(); } catch (e) {} a.remove(); };
    const dvvCodigo = () => {
        const L = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789', r = new Uint32Array(8); crypto.getRandomValues(r);
        return 'DVCL-' + Array.from(r, n => L[n % L.length]).join('').replace(/^(.{4})/, '$1-');
    };
    const dvvData = (dias) => { const d = new Date(Date.now() + dias * 864e5), z = n => String(n).padStart(2, '0');
        return `${z(d.getDate())}-${z(d.getMonth() + 1)}-${d.getFullYear()} ${z(d.getHours())}:${z(d.getMinutes())}:${z(d.getSeconds())}`; };
    let dvvOcupado = false;
    function dvvGerar(valor, bt) {
        if (dvvOcupado) return; dvvOcupado = true;
        bt.classList.add('gerando'); document.querySelectorAll('.dvv-val').forEach(b => b.disabled = true);
        const code = dvvCodigo(), dias = +dvvEscolha('validade'), f = new FormData();
        f.append('_token', '{{ csrf_token() }}');
        f.append('code', code);
        f.append('memo', 'Gerado no painel');
        f.append('credits', valor);
        f.append('uses', dvvEscolha('usos'));
        if (dias) f.append('expires_at', dvvData(dias));
        fetch('{{ route('admin.vouchers.store') }}', { method: 'POST', body: f, credentials: 'same-origin' })
            .then(() => { location.href = '{{ route('admin.vouchers.index') }}?novo=' + encodeURIComponent(code); })
            .catch(() => { dvvOcupado = false; bt.classList.remove('gerando'); document.querySelectorAll('.dvv-val').forEach(b => b.disabled = false); dvvToast('Sem conexão, tente de novo', true); });
    }
    function dvvApagar(form, code) {
        if (form.dataset.ok) return true;
        Swal.fire({ title: 'Apagar o código?', html: `<code style="font-size:1.1rem">${code}</code><br><small>Quem ainda não resgatou não vai conseguir mais.</small>`,
            showCancelButton: true, confirmButtonText: 'Apagar', cancelButtonText: 'Voltar', confirmButtonColor: '#dc2626', reverseButtons: true })
            .then(r => { if (r.isConfirmed) { form.dataset.ok = 1; form.submit(); } });
        return false;
    }
</script>
@endsection
FIMDVCL
mkdir -p "$(dirname "$L/themes/DVCL/views/home.blade.php")"
cat > "$L/themes/DVCL/views/home.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
    <!-- CONTENT HEADER -->
    <section class="content-header">
        <div class="container-fluid">
            <div class="mb-2 row">
                <div class="col-sm-6">
                    <h1>{{ __('Dashboard') }}</h1>
                </div>
                <div class="col-sm-6">
                    <ol class="breadcrumb float-sm-right">
                        <li class="breadcrumb-item"><a class="text-muted" href="">{{ __('Dashboard') }}</a></li>
                    </ol>
                </div>
            </div>
        </div>
    </section>
    <!-- END CONTENT HEADER -->

    @if (!file_exists(base_path() . '/install.lock') && Auth::User()->hasRole("Admin"))
        <div class="callout callout-danger">
            <h4>{{ __('The installer is not locked!') }}</h4>
            <p>
                {{ __('please create a file called "install.lock" in your dashboard Root directory. Otherwise no settings will beloaded!') }}
            </p>
            <a href="/install?step=7"><button class="btn btn-outline-danger">{{ __('or click here') }}</button></a>
        </div>
    @endif

    @if ($general_settings->alert_enabled && !empty($general_settings->alert_message))
        <div class="alert mt-4 alert-{{ $general_settings->alert_type }}" role="alert">
            {!! $general_settings->alert_message !!}
        </div>
    @endif
<!-- MAIN CONTENT -->
<section class="content">
    <div class="container-fluid">
        <!-- DVCLhost: boas-vindas com saldo, servidores e quanto o saldo dura -->
        @php
            $dvbNome = Auth::user()->name;
            $dvbServ = Auth::user()->servers()->count();
            $dvbLig = Auth::user()->servers()->whereNull('suspended')->count();
            $dvbUn = ['days' => ['dia', 'dias'], 'hours' => ['hora', 'horas'], 'minutes' => ['minuto', 'minutos'], 'minute' => ['minuto', 'minutos']];
            $dvbDura = null;
            if (isset($timeLeft) && $timeLeft && isset($credits, $usage) && $credits > 10 && $usage > 0) {
                $dvbV = (int) $timeLeft['value'];
                $dvbU = $dvbUn[$timeLeft['unit']] ?? [$timeLeft['unit'], $timeLeft['unit']];
                $dvbDura = number_format($dvbV, 0, ',', '.') . ' ' . ($dvbV == 1 ? $dvbU[0] : $dvbU[1]);
            }
        @endphp
        <div class="dvb">
            <span class="dvb-av"><svg viewBox="0 0 24 24" fill="currentColor"><circle cx="12" cy="8" r="4.2"/><path d="M4 20.5c0-4.1 3.6-7 8-7s8 2.9 8 7v.5H4z"/></svg></span>
            <div class="dvb-meio">
            <span class="dvb-oi" id="dvbOi">Olá,</span>
            <b class="dvb-nome">{{ $dvbNome }}</b>
            <p class="dvb-tx">
                Você tem <b class="v">{{ Currency::formatForDisplay(Auth::user()->credits, 0) }} {{ $general_settings->credits_display_name }}</b>
                @if ($dvbServ == 0)
                    e ainda nenhum servidor. Crie o primeiro aqui embaixo.
                @else
                    e <b class="r">{{ $dvbServ }} {{ $dvbServ == 1 ? 'servidor' : 'servidores' }}</b>@if ($dvbLig < $dvbServ) ({{ $dvbLig }} {{ $dvbLig == 1 ? 'ligado' : 'ligados' }})@else {{ $dvbServ == 1 ? 'ligado' : 'ligados' }}@endif.
                    @if ($dvbDura) Dá pra manter por <b class="a">{{ $dvbDura }}</b>.@endif
                @endif
            </p>
            </div>
            <span class="dvb-coroa"><svg viewBox="0 0 24 24" fill="currentColor"><path d="M3 8l4.5 4L12 5l4.5 7L21 8l-2 10H5z"/><rect x="5" y="19" width="14" height="2" rx="1"/></svg></span>
        </div>
        <script>
            (function () {
                var h = new Date().getHours(), el = document.getElementById('dvbOi');
                if (el) el.textContent = (h >= 5 && h < 12 ? 'Bom dia,' : h >= 12 && h < 18 ? 'Boa tarde,' : 'Boa noite,');
            })();
        </script>
        <!-- DVCLhost: ações rápidas -->
        @php
            $dvMin = (int) \Illuminate\Support\Facades\DB::table('products')->where('disabled', 0)->min('price');
            $dvSaldo = (int) Auth::user()->getRawOriginal('credits');
            $dvSemServ = Auth::user()->servers()->count() == 0;
            $dvComece = $dvSemServ ? ($dvMin > 0 && $dvSaldo < $dvMin ? 'loja' : 'criar') : null;
        @endphp
        <style>
            .dvh { margin: 6px 0 20px; }
            .dvh-tit { display: flex; align-items: flex-end; justify-content: space-between; gap: 10px; margin: 0 2px 10px; }
            .dvh-tit b { display: block; font-size: 1.12rem; font-weight: 900; color: #fff; letter-spacing: .2px; }
            .dvh-tit small { display: block; font-size: .78rem; color: #b9a6dd; }
            .dvh-tit .dvh-dedo { flex: none; display: inline-flex; align-items: center; gap: 5px; padding: 4px 10px; border-radius: 99px; font-size: .7rem; font-weight: 800;
                color: #f5d0fe; background: rgba(232, 121, 249, .14); border: 1px solid rgba(232, 121, 249, .4); }
            .dvh-tit .dvh-dedo svg { width: 14px; height: 14px; animation: dvhToque 1.6s ease-in-out infinite; }
            @keyframes dvhToque { 0%, 100% { transform: translateY(0); } 50% { transform: translateY(-3px); } }

            .dvh a { text-decoration: none !important; -webkit-tap-highlight-color: transparent; }
            .dvh-prin { position: relative; display: flex; align-items: center; gap: 14px; padding: 18px 16px; margin-bottom: 10px; border-radius: 20px; overflow: hidden; color: #fff !important;
                background: linear-gradient(125deg, rgba(124, 58, 237, .95), rgba(192, 38, 211, .82)); border: 1px solid rgba(240, 171, 252, .55);
                box-shadow: 0 12px 34px rgba(124, 58, 237, .45), inset 0 1px 0 rgba(255, 255, 255, .25); transition: transform .15s, box-shadow .2s; }
            .dvh-prin::before { content: ""; position: absolute; inset: 0; background: linear-gradient(105deg, transparent 35%, rgba(255, 255, 255, .22) 50%, transparent 65%);
                transform: translateX(-100%); animation: dvhBrilho 4.5s ease-in-out infinite; pointer-events: none; }
            @keyframes dvhBrilho { 0%, 60% { transform: translateX(-100%); } 85%, 100% { transform: translateX(100%); } }
            .dvh-prin:hover { box-shadow: 0 16px 40px rgba(192, 38, 211, .55), inset 0 1px 0 rgba(255, 255, 255, .25); }
            .dvh-prin:active, .dvh-it:active { transform: scale(.98); }
            .dvh-prin-ico { flex: none; width: 58px; height: 58px; border-radius: 17px; display: grid; place-items: center;
                background: rgba(255, 255, 255, .16); border: 1px solid rgba(255, 255, 255, .35); }
            .dvh-prin-ico svg { width: 30px; height: 30px; }
            .dvh-prin-txt { flex: 1; min-width: 0; }
            .dvh-prin-txt b { display: block; font-size: 1.15rem; font-weight: 900; line-height: 1.2; }
            .dvh-prin-txt small { display: block; margin-top: 2px; font-size: .8rem; color: rgba(255, 255, 255, .85); line-height: 1.35; }
            .dvh-passos { display: flex; flex-wrap: wrap; gap: 5px; margin-top: 8px; }
            .dvh-passos span { padding: 2px 8px; border-radius: 99px; font-size: .66rem; font-weight: 800; background: rgba(0, 0, 0, .22); border: 1px solid rgba(255, 255, 255, .2); }
            .dvh-ir { flex: none; width: 40px; height: 40px; border-radius: 50%; display: grid; place-items: center; color: #7c3aed; background: #fff;
                box-shadow: 0 4px 14px rgba(0, 0, 0, .3); }
            .dvh-ir svg { width: 20px; height: 20px; }

            .dvh-lista { display: grid; gap: 9px; }
            @media (min-width: 992px) { .dvh-lista { grid-template-columns: repeat(3, 1fr); } }
            .dvh-it { position: relative; display: flex; align-items: center; gap: 12px; padding: 13px 12px 13px 13px; border-radius: 17px; color: #fff !important;
                background: rgba(18, 8, 34, .78); border: 1px solid rgba(192, 132, 252, .22); transition: transform .15s, border-color .2s, background .2s; }
            .dvh-it:hover { border-color: var(--c); background: rgba(30, 12, 54, .85); }
            .dvh-it-ico { flex: none; width: 46px; height: 46px; border-radius: 14px; display: grid; place-items: center; color: var(--c);
                background: color-mix(in srgb, var(--c) 16%, transparent); border: 1px solid color-mix(in srgb, var(--c) 45%, transparent); }
            .dvh-it-ico svg { width: 24px; height: 24px; }
            .dvh-it-txt { flex: 1; min-width: 0; }
            .dvh-it-txt b { display: block; font-size: .97rem; font-weight: 900; }
            .dvh-it-txt small { display: block; font-size: .76rem; color: #b9a6dd; line-height: 1.35; }
            .dvh-seta { flex: none; width: 30px; height: 30px; border-radius: 10px; display: grid; place-items: center; color: var(--c);
                background: color-mix(in srgb, var(--c) 12%, transparent); }
            .dvh-seta svg { width: 16px; height: 16px; }

            .dvh-comece { position: absolute; top: -8px; right: 12px; z-index: 2; padding: 3px 9px; border-radius: 99px; font-size: .62rem; font-weight: 900; letter-spacing: .8px;
                color: #052e16; background: #4ade80; box-shadow: 0 0 0 3px rgba(74, 222, 128, .25), 0 4px 12px rgba(0, 0, 0, .35); animation: dvhPulsa 1.8s ease-in-out infinite; }
            .dvh-prin .dvh-comece { top: 10px; right: 64px; }
            .dvh-it.destaque { border-color: rgba(74, 222, 128, .6); box-shadow: 0 0 0 3px rgba(74, 222, 128, .12); }
            .dvh-lista .dvh-it.destaque { margin-top: 6px; }
            @keyframes dvhPulsa { 50% { box-shadow: 0 0 0 6px rgba(74, 222, 128, 0), 0 4px 12px rgba(0, 0, 0, .35); } }
        
    .dvb { margin: 4px 0 26px; padding: 12px 14px; border-radius: 18px; background: linear-gradient(120deg, rgba(124, 58, 237, .45), rgba(14, 6, 28, .55));
        backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px); border: 1.5px solid rgba(232, 121, 249, .5); }
    .dvb-oi { font-style: italic; font-weight: 800; font-size: 13px; color: #e9d5ff; }
    .dvb-nome { display: block; font-style: italic; font-weight: 900; font-size: 24px; line-height: 1.1;
        background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%); -webkit-background-clip: text; background-clip: text; color: transparent;
        filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)) drop-shadow(0 0 8px rgba(192, 132, 252, .4)); }
    .dvb-tx { margin: 6px 0 0; font-style: italic; font-weight: 700; font-size: 13.5px; color: #e9d5ff; line-height: 1.45; }
    .dvb-tx b.v { color: #4ade80; } .dvb-tx b.r { color: #c084fc; } .dvb-tx b.a { color: #fbbf24; }

    /* ===== AÇÕES: criar em destaque + ícones de app ===== */
    .dvx { margin: 0 0 28px; }
    .dvx a { text-decoration: none !important; color: #fff !important; -webkit-tap-highlight-color: transparent; }
    .dvx-criar { position: relative; display: flex; align-items: center; gap: 11px; padding: 11px 12px; border-radius: 17px;
        background: linear-gradient(120deg, #7c3aed, #c026d3); box-shadow: 0 0 0 1.5px rgba(232, 121, 249, .8), 0 0 20px rgba(192, 38, 211, .45); transition: transform .15s; }
    .dvx-criar:active, .dvx-app:active { transform: scale(.97); }
    .dvx-hex { flex: none; width: 42px; height: 48px; display: grid; place-items: center; background: rgba(255, 255, 255, .2);
        clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%); }
    .dvx-hex svg { width: 21px; height: 21px; }
    .dvx-criar-tx { flex: 1; min-width: 0; }
    .dvx-criar-tx b { display: block; font-style: italic; font-weight: 900; font-size: 18px; line-height: 1.1; }
    .dvx-criar-tx small { display: block; font-style: italic; font-size: 11.5px; color: #f5d0fe; }
    .dvx-ir { flex: none; width: 36px; height: 36px; border-radius: 50%; display: grid; place-items: center; background: #fff; color: #7c3aed !important; }
    .dvx-ir svg { width: 17px; height: 17px; }
    .dvx-comece { position: absolute; top: -8px; right: 12px; z-index: 2; padding: 2px 8px; border-radius: 99px; font-style: italic; font-size: 9.5px; font-weight: 900;
        letter-spacing: .6px; color: #422006; background: #fde047; box-shadow: 0 0 12px rgba(253, 224, 71, .6); }
    .dvx-apps { display: grid; grid-template-columns: repeat(auto-fit, minmax(70px, 1fr)); gap: 8px; margin-top: 18px; }
    .dvx-app { position: relative; display: flex; flex-direction: column; align-items: center; gap: 6px; text-align: center; transition: transform .15s; }
    .dvx-ic { width: 58px; height: 58px; border-radius: 17px; display: grid; place-items: center; background: linear-gradient(135deg, var(--a), var(--b));
        box-shadow: 0 6px 16px color-mix(in srgb, var(--a) 45%, transparent), inset 0 1px 0 rgba(255, 255, 255, .3); }
    .dvx-ic svg { width: 26px; height: 26px; }
    .dvx-app b { font-style: italic; font-weight: 900; font-size: 11.5px; line-height: 1.15; }
    .dvx-app.destaque .dvx-ic { animation: dvhPulsa 1.6s ease-in-out infinite; box-shadow: 0 0 0 3px rgba(253, 224, 71, .6); }
    .dvx-app .dvx-comece { top: -7px; right: 50%; transform: translateX(50%); white-space: nowrap; }
</style>
        <div class="dvx">
            <a href="{{ route('servers.create') }}" class="dvx-criar">
                @if ($dvComece === 'criar')<span class="dvx-comece">COMECE AQUI</span>@endif
                <span class="dvx-hex"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="7" rx="2"/><rect x="3" y="13" width="18" height="7" rx="2"/><path d="M7 7.5h.01M7 16.5h.01M15 16.5h4M17 14.5v4"/></svg></span>
                <span class="dvx-criar-tx"><b>Criar servidor</b><small>Seu bot, site ou Telegram no ar 24 horas</small></span>
                <span class="dvx-ir"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.8" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12h14M13 6l6 6-6 6"/></svg></span>
            </a>
            <div class="dvx-apps">
                <a href="{{ route('store.index') }}" class="dvx-app {{ $dvComece === 'loja' ? 'destaque' : '' }}" style="--a:#f59e0b;--b:#c2410c">
                    @if ($dvComece === 'loja')<span class="dvx-comece">COMECE</span>@endif
                    <span class="dvx-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><ellipse cx="12" cy="6.5" rx="7" ry="3"/><path d="M5 6.5v5c0 1.7 3.1 3 7 3s7-1.3 7-3v-5"/><path d="M5 11.5v5c0 1.7 3.1 3 7 3s7-1.3 7-3v-5"/></svg></span><b>Comprar</b>
                </a>
                <a href="{{ route('ticket.new') }}" class="dvx-app" style="--a:#38bdf8;--b:#1d4ed8"><span class="dvx-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 11.5a8.5 8.5 0 0 1-12.4 7.6L3.5 20.5l1.4-4.7A8.5 8.5 0 1 1 21 11.5Z"/><path d="M8.5 11.5h.01M12 11.5h.01M15.5 11.5h.01"/></svg></span><b>Suporte</b></a>
                <a href="/ajuda/" class="dvx-app" style="--a:#4ade80;--b:#15803d"><span class="dvx-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 5a2 2 0 0 1 2-2h13v16H6a2 2 0 0 0-2 2V5Z"/><path d="M4 19a2 2 0 0 1 2-2h13"/><path d="M10 8.5a2 2 0 1 1 2.6 1.9c-.4.2-.6.5-.6.9v.4M12 13.5h.01"/></svg></span><b>Ajuda</b></a>
                @if (Auth::user()->hasRole('Admin'))
                <a href="/admin/bots-prontos" class="dvx-app" style="--a:#e879f9;--b:#a21caf"><span class="dvx-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><rect x="4" y="8" width="16" height="12" rx="3"/><path d="M12 8V4M9 4h6"/><circle cx="9" cy="13.5" r="1.3"/><circle cx="15" cy="13.5" r="1.3"/><path d="M9.5 17.3h5"/></svg></span><b>Bots Prontos</b></a>
                @endif
            </div>
        </div>
        <div class="row">
            <div class="col-md-6">
                @php
                    // os emojis do aviso viram ícones desenhados (dvcl-tabelas.js)
                    $dvAviso = $website_settings->motd_enabled ? trim((string) $website_settings->motd_message) : '';
                    $dvNovidades = isset($useful_links_dashboard) ? $useful_links_dashboard->count() : 0;
                @endphp
                @php
                    $dvAdm6 = Auth::user()->hasRole('Admin');
                    $dvLinks6 = ($website_settings->useful_links_enabled && isset($useful_links_dashboard)) ? $useful_links_dashboard : collect();
                    $dvCores6 = [['#a78bfa', '#6d28d9'], ['#4ade80', '#15803d'], ['#f87171', '#b91c1c'], ['#38bdf8', '#1d4ed8'], ['#f472b6', '#be185d'], ['#facc15', '#a16207']];
                @endphp
                <div class="dvhx-box">
                <div class="dvhx-tit"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 12a9 9 0 1 0 3-6.7L3 8"/><path d="M3 3v5h5M12 7v5l3 2"/></svg><b>Atalhos</b><small>Acesso rápido às suas funções</small></div>
                <div class="dvhx">
                    @if ($dvAviso !== '')
                        <button type="button" class="dvhx-it" style="--a:#fbbf24;--b:#c2410c" onclick="dvAvisoAbrir()"><span class="dvhx-h"><span class="dvhx-in"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.7 21a2 2 0 0 1-3.4 0"/></svg></span></span><i class="dvc-n">1</i><b>Avisos</b></button>
                    @endif
                    <button type="button" class="dvhx-it" style="--a:#a855f7;--b:#7c3aed" onclick="dvgAbrir()"><span class="dvhx-h"><span class="dvhx-in"><svg viewBox="0 0 24 24" fill="currentColor"><path d="M8 5v14l11-7z"/></svg></span></span><b>Passo a passo</b></button>
                    @foreach ($dvLinks6 as $dvI => $dvL)
                        @php $dvC = $dvCores6[$dvI % count($dvCores6)]; @endphp
                        <div class="dvhx-it" style="--a:{{ $dvC[0] }};--b:{{ $dvC[1] }}">
                            <a href="{{ $dvL->link }}" target="_blank" rel="noopener" class="dvhx-lk"><span class="dvhx-h"><span class="dvhx-in"><i class="{{ $dvL->icon ?: 'fas fa-link' }}"></i></span></span><b>{{ $dvL->title }}</b></a>
                            @if ($dvAdm6)<a class="dvhx-ed" title="Editar" href="{{ route('admin.usefullinks.edit', $dvL->id) }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/></svg></a>@endif
                        </div>
                    @endforeach
                    @if ($dvAdm6)
                        @php $dvNatal = file_exists(storage_path('app/dvcl-natal')); @endphp
                        <form method="POST" action="{{ url('/admin/dvcl-natal') }}" class="dvhx-it dvhx-natal {{ $dvNatal ? 'on' : '' }}" style="--a:#22c55e;--b:#b91c1c;margin:0">
                            @csrf
                            <button type="submit" style="all:unset;display:contents;cursor:pointer"><span class="dvhx-h"><span class="dvhx-in"><svg viewBox="0 0 24 24" fill="currentColor"><path d="M12 2l4 6h-2.5l3.5 5h-2.5l4 6H5.5l4-6H7l3.5-5H8z"/><rect x="10.5" y="19" width="3" height="3" rx=".5"/></svg></span></span><b>Natal: {{ $dvNatal ? 'ligado' : 'desligado' }}</b></button>
                        </form>
                    @endif
                    @if ($dvAdm6 && $website_settings->useful_links_enabled)
                        <a href="{{ route('admin.usefullinks.create') }}" class="dvhx-it dvhx-add" style="--a:#94a3b8;--b:#475569"><span class="dvhx-h"><span class="dvhx-in"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg></span></span><b>Adicionar</b></a>
                    @endif
                </div>
                </div>
                @if ($dvAviso !== '')
                    <div class="dva2" id="dvAviso" onclick="if (event.target === this) dvAvisoFechar()">
                        <div class="dva2-cx" role="dialog" aria-modal="true" aria-label="Avisos">
                            <div class="dva2-topo"><span class="dva2-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.7 21a2 2 0 0 1-3.4 0"/></svg></span><b>Avisos</b><button type="button" class="dva2-x" onclick="dvAvisoFechar()" aria-label="Fechar">×</button></div>
                            <div class="dva2-corpo">{!! $dvAviso !!}</div>
                            <button type="button" class="dva2-ok" onclick="dvAvisoFechar()">Entendi</button>
                        </div>
                    </div>
                    <script>
                        function dvAvisoAbrir() { var m = document.getElementById('dvAviso'); if (m) { m.classList.add('on'); document.body.style.overflow = 'hidden'; } try { localStorage.setItem('dvAvisoVisto', '{{ md5($dvAviso) }}'); } catch (e) {} var n = document.querySelector('.dvc-n'); if (n) n.remove(); }
                        function dvAvisoFechar() { var m = document.getElementById('dvAviso'); if (m) m.classList.remove('on'); document.body.style.overflow = ''; }
                        try { if (localStorage.getItem('dvAvisoVisto') === '{{ md5($dvAviso) }}') { var n0 = document.querySelector('.dvc-n'); if (n0) n0.remove(); } } catch (e) {}
                    </script>
                @endif
                <style>
                    .dvc { display: flex; flex-wrap: wrap; gap: 6px; margin: 0 0 28px; }
                    .dvc-chip { display: inline-flex; align-items: center; gap: 6px; padding: 4px 10px 4px 4px; border-radius: 999px; cursor: pointer; color: #fff;
                        background: rgba(14, 6, 28, .65); backdrop-filter: blur(6px); -webkit-backdrop-filter: blur(6px);
                        border: 1.5px solid color-mix(in srgb, var(--a) 60%, transparent); transition: transform .15s; }
                    .dvc-chip:active { transform: scale(.95); }
                    .dvc-ic { width: 26px; height: 26px; border-radius: 50%; display: grid; place-items: center; background: linear-gradient(135deg, var(--a), var(--b)); }
                    .dvc-ic svg { width: 13px; height: 13px; }
                    .dvc-chip b { font-style: italic; font-weight: 900; font-size: 12px; white-space: nowrap; }
                    .dvc-n { font-style: normal; font-size: 10px; font-weight: 900; padding: 1px 6px; border-radius: 7px; background: #ef4444; animation: dvcPisca 1.6s ease-in-out infinite; }
                    @keyframes dvcPisca { 50% { box-shadow: 0 0 0 4px rgba(239, 68, 68, .25); } }

                    .dvhx-tit { margin: 0 2px 12px; font-style: italic; font-weight: 900; font-size: 19px;
                        background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%); -webkit-background-clip: text; background-clip: text; color: transparent;
                        filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)) drop-shadow(0 0 8px rgba(192, 132, 252, .4)); }
                    .dvhx { display: flex; gap: 6px; overflow-x: auto; padding: 4px 2px 6px; margin: 0 0 28px; scrollbar-width: none; }
                    .dvhx::-webkit-scrollbar { display: none; }
                    .dvhx-it { position: relative; flex: none; width: 70px; display: flex; flex-direction: column; align-items: center; gap: 5px; padding: 0; border: 0;
                        background: none; color: #fff !important; text-decoration: none !important; cursor: pointer; }
                    .dvhx-lk { display: contents; color: #fff !important; text-decoration: none !important; }
                    .dvhx-h { width: 58px; height: 66px; display: grid; place-items: center; background: linear-gradient(135deg, var(--a), var(--b));
                        clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%); filter: drop-shadow(0 0 7px var(--a)); transition: transform .15s; }
                    .dvhx-in { width: 52px; height: 60px; display: grid; place-items: center; background: #14061f; color: var(--a); font-size: 20px;
                        clip-path: polygon(50% 0, 100% 25%, 100% 75%, 50% 100%, 0 75%, 0 25%); }
                    .dvhx-in svg { width: 21px; height: 21px; }
                    .dvhx-it:active .dvhx-h { transform: scale(.93); }
                    .dvhx-it b { font-style: italic; font-weight: 900; font-size: 10.5px; line-height: 1.15; text-align: center; max-width: 70px;
                        display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; }
                    .dvhx-it .dvc-n { position: absolute; top: -3px; right: 6px; z-index: 2; }
                    .dvhx-ed { position: absolute; top: -2px; right: 2px; z-index: 2; width: 20px; height: 20px; border-radius: 7px; display: grid; place-items: center;
                        color: #fde68a !important; background: rgba(0, 0, 0, .7); border: 1px solid rgba(250, 204, 21, .5); }
                    .dvhx-ed svg { width: 11px; height: 11px; }
                    .dvhx-add .dvhx-in { color: #cbd5e1; }
                    .dva2 { position: fixed; inset: 0; z-index: 1060; display: none; align-items: center; justify-content: center; padding: 18px; background: rgba(5, 2, 12, .72); backdrop-filter: blur(4px); }
                    .dva2.on { display: flex; }
                    .dva2-cx { width: 100%; max-width: 440px; max-height: 80vh; overflow: auto; border-radius: 20px; padding: 14px 16px 16px;
                        background: linear-gradient(170deg, rgba(48, 16, 80, .97), rgba(14, 6, 28, .98)); border: 1.5px solid rgba(251, 191, 36, .55);
                        box-shadow: 0 20px 50px rgba(0, 0, 0, .6), 0 0 24px rgba(251, 191, 36, .2); animation: dva2Entra .25s ease; }
                    @keyframes dva2Entra { from { transform: translateY(14px) scale(.97); opacity: 0; } }
                    .dva2-topo { display: flex; align-items: center; gap: 9px; margin-bottom: 10px; }
                    .dva2-ic { width: 32px; height: 32px; border-radius: 10px; display: grid; place-items: center; background: linear-gradient(135deg, #fbbf24, #c2410c); }
                    .dva2-ic svg { width: 16px; height: 16px; }
                    .dva2-topo b { flex: 1; font-style: italic; font-weight: 900; font-size: 18px; color: #fff; }
                    .dva2-x { width: 32px; height: 32px; border: 0; border-radius: 10px; font-size: 20px; line-height: 1; color: #fff; background: rgba(255, 255, 255, .08); cursor: pointer; }
                    .dva2-corpo { font-size: 14px; color: #e9d5ff; line-height: 1.55; }
                    .dva2-corpo h1, .dva2-corpo h2, .dva2-corpo h3, .dva2-corpo h4 { font-style: italic; font-weight: 900; font-size: 17px; color: #fff; margin: 0 0 8px; }
                    .dva2-corpo a { color: #f0abfc; font-weight: 700; }
                    .dva2-corpo p { margin: 0 0 8px; }
                    .dva2-ok { width: 100%; height: 44px; margin-top: 12px; border: 0; border-radius: 13px; cursor: pointer; font-style: italic; font-weight: 900; font-size: 15px; color: #fff;
                        background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 8px 20px rgba(168, 85, 247, .4); }
                </style>

                <!-- /.card -->
                @php
                    $dvU = Auth::user();
                    $dvPrimeiro = \Illuminate\Support\Str::of(trim((string) $dvU->name))->explode(' ')->first();
                    $dvTermDados = [
                        'usuario' => \Illuminate\Support\Str::of($dvU->name)->ascii()->lower()->replaceMatches('/[^a-z0-9]+/', '')->limit(12, '')->toString() ?: 'cliente',
                        'nome' => $dvPrimeiro ? \Illuminate\Support\Str::ucfirst(\Illuminate\Support\Str::limit($dvPrimeiro, 18, '')) : '',
                        'desde' => optional($dvU->created_at)->format('d/m/Y'),
                        'servidores' => $dvU->servers()->count(),
                        'suspensos' => $dvU->servers()->whereNotNull('suspended')->count(),
                        'saldo' => \App\Facades\Currency::formatForDisplay($dvU->credits),
                        'links' => $useful_links_dashboard->pluck('title')->take(3)->values(),
                        'rotas' => ['loja' => route('store.index'), 'criar' => route('servers.create'), 'servidores' => route('servers.index'), 'suporte' => route('ticket.new')],
                    ];
                @endphp
                <style>
                    .dvt { position: relative; margin-bottom: 18px; padding: 1px; border-radius: 20px; isolation: isolate;
                        background: conic-gradient(from var(--dvt-a, 0deg), rgba(232, 121, 249, .9), rgba(124, 58, 237, .25) 25%, rgba(56, 189, 248, .6) 50%, rgba(124, 58, 237, .25) 75%, rgba(232, 121, 249, .9));
                        animation: dvtGira 7s linear infinite; box-shadow: 0 18px 44px rgba(0, 0, 0, .55), 0 0 40px rgba(168, 85, 247, .25); }
                    @property --dvt-a { syntax: '<angle>'; initial-value: 0deg; inherits: false; }
                    @keyframes dvtGira { to { --dvt-a: 360deg; } }
                    .dvt-in { position: relative; border-radius: 19px; overflow: hidden; background: linear-gradient(180deg, rgba(10, 4, 22, .96), rgba(4, 1, 10, .96)); }
                    .dvt-in::after { content: ""; position: absolute; inset: 0; pointer-events: none; z-index: 3;
                        background: repeating-linear-gradient(0deg, rgba(255, 255, 255, .022) 0 1px, transparent 1px 3px); }
                    .dvt-bar { display: flex; align-items: center; gap: 6px; padding: 10px 12px; background: rgba(255, 255, 255, .035); border-bottom: 1px solid rgba(192, 132, 252, .16); }
                    .dvt-bar > i { width: 10px; height: 10px; border-radius: 50%; background: #f87171; }
                    .dvt-bar > i:nth-child(2) { background: #facc15; } .dvt-bar > i:nth-child(3) { background: #4ade80; }
                    .dvt-bar span { margin-left: 8px; font: 600 11.5px ui-monospace, Menlo, Consolas, monospace; color: #a993cf; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
                    .dvt-bar em { margin-left: auto; flex: none; display: inline-flex; align-items: center; gap: 5px; padding: 2px 8px; border-radius: 99px; font: 800 10px system-ui, sans-serif;
                        letter-spacing: 1px; font-style: normal; color: #86efac; background: rgba(34, 197, 94, .12); border: 1px solid rgba(74, 222, 128, .35); }
                    .dvt-bar em b { width: 6px; height: 6px; border-radius: 50%; background: #4ade80; box-shadow: 0 0 8px #4ade80; animation: dvtPisca 1.6s infinite; }
                    @keyframes dvtPisca { 50% { opacity: .3; } }
                    .dvt-tela { height: 156px; padding: 12px 14px 8px; overflow: hidden; font: 500 12.5px/1.7 ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace; color: #e2e8f0; }
                    .dvt-tela .l { white-space: pre-wrap; word-break: break-word; animation: dvtSurge .25s ease; }
                    @keyframes dvtSurge { from { opacity: 0; transform: translateY(3px); } }
                    .dvt-tela .pr { color: #c084fc; font-weight: 700; } .dvt-tela .dm { color: #64748b; } .dvt-tela .ok { color: #4ade80; font-weight: 700; }
                    .dvt-tela .am { color: #facc15; font-weight: 700; } .dvt-tela .ci { color: #67e8f9; } .dvt-tela .rx { color: #f0abfc; font-weight: 800; }
                    .dvt-tela .gr { background: linear-gradient(90deg, #f0abfc, #a78bfa, #67e8f9); -webkit-background-clip: text; background-clip: text; color: transparent; font-weight: 800; }
                    .dvt-cur { display: inline-block; width: 8px; height: 15px; margin-left: 1px; vertical-align: -3px; background: #e879f9; box-shadow: 0 0 8px #e879f9; animation: dvtPisca 1s steps(1) infinite; }
                    .dvt-cmds { display: flex; gap: 6px; padding: 8px 10px 10px; overflow-x: auto; scrollbar-width: none; border-top: 1px solid rgba(192, 132, 252, .12); }
                    .dvt-cmds::-webkit-scrollbar { display: none; }
                    .dvt-cmds button { flex: none; padding: 6px 11px; border-radius: 99px; cursor: pointer; font: 700 11.5px ui-monospace, Menlo, Consolas, monospace;
                        color: #e9d5ff; background: rgba(168, 85, 247, .12); border: 1px solid rgba(192, 132, 252, .3); transition: .15s; }
                    .dvt-cmds button:active { transform: scale(.95); }
                    .dvt-cmds button.on { color: #fff; border-color: #e879f9; background: rgba(192, 38, 211, .3); }
                    .dvt-cmds button::before { content: "$ "; color: #a855f7; }
                    .dvt-guia-bt { display: flex; align-items: center; gap: 12px; width: 100%; margin: 0; padding: 13px 14px; border: 0; cursor: pointer; text-align: left; color: #fff;
                        background: linear-gradient(110deg, rgba(124, 58, 237, .55), rgba(192, 38, 211, .35)); border-top: 1px solid rgba(232, 121, 249, .35); }
                    .dvt-guia-bt > svg { flex: none; width: 34px; height: 34px; padding: 7px; border-radius: 11px; background: rgba(255, 255, 255, .15); }
                    .dvt-guia-bt b { display: block; font-size: .92rem; font-weight: 900; }
                    .dvt-guia-bt small { display: block; font-size: .72rem; color: rgba(255, 255, 255, .8); }
                    .dvt-guia-bt > span { flex: 1; min-width: 0; }
                    .dvt-guia-bt > i { flex: none; font-style: normal; padding: 5px 11px; border-radius: 99px; font-size: .72rem; font-weight: 900; color: #7c3aed; background: #fff; }

                    /* passo a passo */
                    .dvg { position: fixed; inset: 0; z-index: 2000; display: none; align-items: flex-end; justify-content: center; background: rgba(3, 1, 8, .72); }
                    .dvg.on { display: flex; animation: dvgFundo .2s ease; }
                    @keyframes dvgFundo { from { opacity: 0; } }
                    @media (min-width: 768px) { .dvg { align-items: center; } }
                    .dvg-cx { width: min(520px, 100%); max-height: 92vh; overflow: auto; padding: 16px 16px 18px; border-radius: 24px 24px 0 0; color: #f3e8ff;
                        background: linear-gradient(180deg, #1b0a32, #0a0414); border: 1px solid rgba(232, 121, 249, .45); box-shadow: 0 -10px 40px rgba(168, 85, 247, .3); animation: dvgSobe .3s cubic-bezier(.2, .9, .3, 1); }
                    @media (min-width: 768px) { .dvg-cx { border-radius: 24px; } }
                    @keyframes dvgSobe { from { transform: translateY(30px); opacity: 0; } }
                    .dvg-topo { display: flex; align-items: center; gap: 10px; margin-bottom: 12px; }
                    .dvg-topo b { flex: 1; font-size: 1rem; font-weight: 900; color: #fff; }
                    .dvg-topo small { font-size: .74rem; font-weight: 800; color: #c4b5fd; }
                    .dvg-x { flex: none; width: 32px; height: 32px; border-radius: 10px; border: 1px solid rgba(192, 132, 252, .35); background: rgba(168, 85, 247, .12); color: #e9d5ff; font-size: 18px; cursor: pointer; }
                    .dvg-prog { display: flex; gap: 5px; margin-bottom: 14px; }
                    .dvg-prog i { position: relative; flex: 1; height: 5px; border-radius: 9px; overflow: hidden; background: rgba(192, 132, 252, .18); }
                    .dvg-prog i::after { content: ""; position: absolute; inset: 0; width: 0; border-radius: 9px; background: linear-gradient(90deg, #a855f7, #e879f9); }
                    .dvg-prog i.agora::after { animation: dvgEnche var(--dvg-t, 12s) linear forwards; }
                    .dvg.pausa .dvg-prog i.agora::after { animation-play-state: paused; }
                    @keyframes dvgEnche { to { width: 100%; } }
                    .dvg-prog i.feito { background: #4ade80; } .dvg-prog i.agora { box-shadow: 0 0 10px rgba(232, 121, 249, .45); }
                    .dvg-auto { display: flex; align-items: center; justify-content: center; gap: 6px; margin: -4px 0 12px; font-size: .7rem; font-weight: 700; color: #a993cf; }
                    .dvg-auto button { padding: 3px 10px; border-radius: 99px; border: 1px solid rgba(192, 132, 252, .35); background: rgba(168, 85, 247, .12); color: #e9d5ff; font-size: .7rem; font-weight: 800; cursor: pointer; }
                    .dvg-passo { animation: dvgEntra .28s ease; }
                    @keyframes dvgEntra { from { opacity: 0; transform: translateX(14px); } }
                    .dvg-n { display: inline-block; margin-bottom: 6px; padding: 2px 9px; border-radius: 99px; font-size: .68rem; font-weight: 900; letter-spacing: 1px; color: #f5d0fe; background: rgba(232, 121, 249, .15); border: 1px solid rgba(232, 121, 249, .4); }
                    .dvg-passo h4 { margin: 0 0 6px; font-size: 1.2rem; font-weight: 900; color: #fff; }
                    .dvg-passo p { margin: 0 0 10px; font-size: .86rem; line-height: 1.5; color: #d8c7f5; }
                    .dvg-passo p b { color: #fff; }
                    .dvg-lista { margin: 0 0 12px; padding: 0; list-style: none; display: grid; gap: 7px; }
                    .dvg-lista li { position: relative; padding-left: 22px; font-size: .84rem; line-height: 1.45; color: #e9d5ff; }
                    .dvg-lista li::before { content: ""; position: absolute; left: 4px; top: 7px; width: 8px; height: 8px; border-radius: 3px; background: linear-gradient(135deg, #a855f7, #e879f9); }
                    .dvg-lista li b { color: #fff; }
                    .dvg-cod { margin: 0 0 12px; padding: 11px 12px; border-radius: 14px; font: 500 12px/1.7 ui-monospace, Menlo, Consolas, monospace; color: #e2e8f0;
                        background: #05020c; border: 1px solid rgba(192, 132, 252, .25); white-space: pre-wrap; word-break: break-word; }
                    .dvg-cod .pr { color: #c084fc; font-weight: 700; } .dvg-cod .dm { color: #64748b; } .dvg-cod .ok { color: #4ade80; font-weight: 700; } .dvg-cod .am { color: #facc15; font-weight: 800; } .dvg-cod .ci { color: #67e8f9; }
                    .dvg-dica { display: block; margin: 0 0 12px; padding: 9px 11px; border-radius: 12px; font-size: .78rem; line-height: 1.45; color: #bae6fd; background: rgba(56, 189, 248, .08); border: 1px solid rgba(56, 189, 248, .3); }
                    .dvg-dica b { color: #fff; }
                    .dvg-acao { display: flex; align-items: center; justify-content: center; gap: 7px; width: 100%; padding: 12px; margin-bottom: 12px; border-radius: 13px; font-size: .9rem; font-weight: 900;
                        color: #fff !important; text-decoration: none !important; background: rgba(34, 197, 94, .18); border: 1.5px solid rgba(74, 222, 128, .55); }
                    .dvg-bts { display: flex; gap: 9px; }
                    .dvg-bts button { flex: 1; height: 46px; border-radius: 13px; font-size: .92rem; font-weight: 900; cursor: pointer; border: 1px solid transparent; }
                    .dvg-volta { color: #e9d5ff; background: rgba(168, 85, 247, .1); border-color: rgba(192, 132, 252, .45) !important; }
                    .dvg-volta:disabled { opacity: .35; }
                    .dvg-vai { color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 6px 18px rgba(168, 85, 247, .4); }
                    @media (prefers-reduced-motion: reduce) { .dvt { animation: none; } .dvt-cur, .dvt-bar em b { animation: none; } }
                </style>
                <div class="dvg" id="dvg" onclick="if (event.target === this) dvgFechar()">
                    <div class="dvg-cx" role="dialog" aria-modal="true" aria-label="Passo a passo">
                        <div class="dvg-topo"><b>Passo a passo</b><small id="dvgConta"></small><button type="button" class="dvg-x" onclick="dvgFechar()" aria-label="Fechar">×</button></div>
                        <div class="dvg-prog" id="dvgProg"></div>
                        <div class="dvg-auto"><span id="dvgAutoTxt">Passa sozinho • segure pra pausar</span><button type="button" id="dvgAutoBt">Pausar</button></div>
                        <div id="dvgPasso"></div>
                        <div class="dvg-bts"><button type="button" class="dvg-volta" id="dvgVolta" onclick="dvgIr(-1)">Voltar</button><button type="button" class="dvg-vai" id="dvgVai" onclick="dvgIr(1)">Próximo</button></div>
                    </div>
                </div>

                <script>
                    (function () {
                        const D = @json($dvTermDados), tela = document.getElementById('dvtTela');
                        if (!tela) return;
                        const limpo = (t) => String(t || '').replace(/[<>&"]/g, '');
                        const pr = `<span class="pr">${limpo(D.usuario)}</span><span class="dm">:~$</span> `;
                        const n = D.servidores, s = D.suspensos, nome = limpo(D.nome);
                        const h = new Date().getHours();
                        const sauda = h < 5 ? 'Boa madrugada' : h < 12 ? 'Bom dia' : h < 18 ? 'Boa tarde' : 'Boa noite';
                        const C = {
                            'bem-vindo': [
                                `<span class="gr">${sauda}${nome ? ', ' + nome : ''}!</span> Que bom ter você aqui.`,
                                n ? `<span class="dm">› seus bots estão no ar te esperando</span>` : `<span class="dm">› sua conta tá pronta, bora colocar seu bot no ar?</span>`,
                                ...(D.desde ? [`<span class="dm">› membro da DVCLhost desde ${limpo(D.desde)}</span>`] : [])],
                            'status': [
                                n ? `<span class="ok">[OK]</span> ${n} ${n == 1 ? 'servidor' : 'servidores'} na sua conta` : `<span class="am">[!]</span> nenhum servidor ainda <span class="dm">• toque em passo a passo</span>`,
                                s ? `<span class="am">[!]</span> ${s} suspenso${s == 1 ? '' : 's'} <span class="dm">• compre DVCLcoins pra reativar</span>` : `<span class="ok">[OK]</span> hospedagem ligada <span class="dm">• 24h</span>`],
                            'saldo': [`<span class="am">◆</span> <span class="rx">${limpo(D.saldo)}</span> DVCLcoins`, n ? `<span class="dm">› renovação automática ativa</span>` : `<span class="dm">› toque em Criar servidor pra começar</span>`],
                            ...(D.links.length ? { 'novidades': D.links.map(t => `<span class="ci">→</span> ${limpo(t)}`) } : {}),
                            'ajuda': [`<span class="ci">→</span> passo a passo <span class="dm">• toque no botão aqui embaixo</span>`, `<span class="ci">→</span> Suporte <span class="dm">• fale com a gente</span>`],
                        };
                        const ordem = Object.keys(C);
                        let geracao = 0, idx = 0;
                        const espera = (ms) => new Promise(r => setTimeout(r, ms));
                        const linha = (html) => { const d = document.createElement('div'); d.className = 'l'; d.innerHTML = html; tela.appendChild(d); while (tela.scrollHeight > tela.clientHeight && tela.children.length > 1) tela.removeChild(tela.firstChild); return d; };
                        const cursor = '<span class="dvt-cur"></span>';
                        async function digitar(cmd, g, rapido) {
                            const l = linha(pr + cursor);
                            await espera(rapido ? 120 : 450); if (g !== geracao) return false;
                            for (let i = 1; i <= cmd.length; i++) { l.innerHTML = pr + cmd.slice(0, i) + cursor; await espera((rapido ? 25 : 45) + Math.random() * (rapido ? 25 : 55)); if (g !== geracao) return false; }
                            await espera(200); l.innerHTML = pr + cmd;
                            for (const x of C[cmd]) { await espera(150); if (g !== geracao) return false; linha(x); }
                            return true;
                        }
                        async function loop(g) {
                            for (;;) {
                                const cmd = ordem[idx % ordem.length]; idx++;
                                if (!(await digitar(cmd, g))) return;
                                await espera(1900); if (g !== geracao) return;
                                if (idx % ordem.length === 0) { await espera(500); tela.innerHTML = ''; }
                            }
                        }
                        if (window.matchMedia('(prefers-reduced-motion: reduce)').matches) { linha(pr + 'bem-vindo'); C['bem-vindo'].forEach(x => linha(x)); linha(pr + cursor); }
                        else loop(geracao);

                        // ---------- passo a passo ----------
                        const R = D.rotas;
                        const P = [
                            { t: 'Compre DVCLcoins', txt: 'DVCLcoins é a moeda da hospedagem. É com ela que você paga o servidor do seu bot.',
                              itens: ['Toque em <b>Comprar DVCLcoins</b>', 'Escolha um pacote', 'Pague no <b>Pix</b> com o QR Code ou o copia e cola', 'As moedas <b>caem na sua conta na hora</b>'],
                              cod: `<span class="pr">pix</span><span class="dm">:~$</span> pagar\n<span class="ok">[OK]</span> pagamento aprovado\n<span class="am">◆</span> moedas na sua conta`,
                              acao: ['Ir pra loja', R.loja] },
                            { t: 'Crie o servidor', txt: 'O servidor é o "computador" que deixa seu bot ligado 24 horas.',
                              itens: ['Toque em <b>Criar servidor</b>', 'Dê um <b>nome</b> (só você vê)', 'Escolha o tipo: <b>Bot Pronto</b> (escolha 1 dos bots) ou <b>Meu Próprio Bot</b> (seu link do GitHub ou seu arquivo)', 'Escolha o <b>plano</b> e toque em <b>Criar servidor</b>'],
                              acao: ['Criar servidor', R.criar] },
                            { t: 'Abra o painel', txt: 'O painel é onde você controla o seu bot.',
                              itens: ['Vá em <b>Servidores</b>', 'No seu servidor, toque em <b>Painel</b>', 'Vai abrir o <b>Terminal</b>, a tela preta onde o bot mostra o que está fazendo'],
                              dica: 'Subiu seu próprio bot em arquivo? Antes de ligar, entre em <b>Arquivos</b>, toque em <b>Upload</b>, envie o <b>.zip</b> e depois em <b>Unarchive</b>.',
                              acao: ['Ver meus servidores', R.servidores] },
                            { t: 'Ligue o bot', txt: 'Agora é só ligar.',
                              itens: ['No Terminal, toque no botão verde <b>Ligar</b>', 'Espere instalar. As linhas vão aparecendo no Terminal', 'Na primeira vez pode levar uns minutinhos'],
                              cod: `<span class="dm">› instalando pacotes...</span>\n<span class="ok">[OK]</span> pronto\n<span class="dm">› iniciando o bot...</span>` },
                            { t: 'Conecte seu número', txt: 'O bot vai pedir pra conectar no seu WhatsApp. É igual conectar o WhatsApp Web.',
                              itens: ['Se o bot pedir o número, digite no campo <b>Digite um comando</b>, embaixo do Terminal, com DDI e DDD. Exemplo: <b>5516999999999</b>', 'Ele mostra um <b>código de 8 letras</b>', 'No WhatsApp: <b>Configurações → Aparelhos conectados → Conectar aparelho → Conectar com número de telefone</b>', 'Digite o código. Pronto!'],
                              cod: `<span class="dm">digite seu número:</span> 5516999999999\n<span class="am">código de conexão: ABCD-1234</span>\n<span class="ok">[OK]</span> conectado!`,
                              dica: 'Apareceu um <b>QR Code</b> em vez de pedir o número? Escaneie ele em <b>Aparelhos conectados → Conectar aparelho</b>.' },
                            { t: 'Pronto, seu bot está no ar!', txt: 'Ele fica ligado 24 horas, sem depender do seu celular.',
                              itens: ['<b>Reiniciar</b>: quando o bot travar ou depois de mudar algo', '<b>Desligar</b>: quando quiser parar o bot', 'Saldo acabando? Compre mais DVCLcoins e o servidor continua'],
                              dica: 'Ficou com dúvida em algum passo? Abra um ticket em <b>Suporte</b> que a gente te ajuda.',
                              acao: ['Falar com o suporte', R.suporte] },
                        ];
                        let atual = 0, timer = null, pausado = false, restante = 0, inicio = 0;
                        const tempo = (p) => Math.max(9000, 3500 + (p.txt.length + p.itens.join('').replace(/<[^>]+>/g, '').length + (p.dica || '').length) * 38);
                        const parar = () => { clearTimeout(timer); timer = null; };
                        const agendar = (ms) => { parar(); inicio = Date.now(); restante = ms; timer = setTimeout(() => { if (atual < P.length - 1) { atual++; desenhar(); } else { pausar(true); } }, ms); };
                        function pausar(v) {
                            pausado = v; el('dvg').classList.toggle('pausa', v);
                            el('dvgAutoBt').textContent = v ? 'Continuar' : 'Pausar';
                            el('dvgAutoTxt').textContent = v ? (atual === P.length - 1 ? 'Chegou no fim' : 'Pausado') : 'Passa sozinho • segure pra pausar';
                            if (v) { parar(); restante = Math.max(0, restante - (Date.now() - inicio)); } else { agendar(restante || tempo(P[atual])); }
                        }
                        try { atual = Math.min(P.length - 1, Math.max(0, +(localStorage.getItem('dvgPasso') || 0))); } catch (e) {}
                        const el = (id) => document.getElementById(id);
                        function desenhar() {
                            const p = P[atual];
                            el('dvgConta').textContent = `${atual + 1} de ${P.length}`;
                            const ms = tempo(p);
                            el('dvgProg').innerHTML = P.map((_, i) => `<i class="${i < atual ? 'feito' : i === atual ? 'agora' : ''}"></i>`).join('');
                            el('dvgProg').style.setProperty('--dvg-t', ms + 'ms');
                            el('dvgPasso').innerHTML = `<div class="dvg-passo"><span class="dvg-n">PASSO ${atual + 1}</span><h4>${p.t}</h4><p>${p.txt}</p>`
                                + `<ul class="dvg-lista">${p.itens.map(x => `<li>${x}</li>`).join('')}</ul>`
                                + (p.cod ? `<div class="dvg-cod">${p.cod}</div>` : '')
                                + (p.dica ? `<div class="dvg-dica">${p.dica}</div>` : '')
                                + (p.acao ? `<a class="dvg-acao" href="${p.acao[1]}">${p.acao[0]} →</a>` : '') + '</div>';
                            el('dvgVolta').disabled = atual === 0;
                            el('dvgVai').textContent = atual === P.length - 1 ? 'Concluir' : 'Próximo';
                            try { localStorage.setItem('dvgPasso', atual); } catch (e) {}
                            restante = ms;
                            if (el('dvg').classList.contains('on')) { if (pausado) { pausar(false); } else agendar(ms); }
                        }
                        window.dvgAbrir = () => { el('dvg').classList.add('on'); pausado = false; el('dvg').classList.remove('pausa'); el('dvgAutoBt').textContent = 'Pausar'; el('dvgAutoTxt').textContent = 'Passa sozinho • segure pra pausar'; desenhar(); document.body.style.overflow = 'hidden'; };
                        window.dvgFechar = () => { parar(); el('dvg').classList.remove('on'); document.body.style.overflow = ''; };
                        el('dvgAutoBt').onclick = () => pausar(!pausado);
                        const cx = document.querySelector('.dvg-cx');
                        let segurando = false;
                        cx.addEventListener('pointerdown', (e) => { if (e.target.closest('button, a') || pausado) return; segurando = true; pausar(true); });
                        ['pointerup', 'pointercancel', 'pointerleave'].forEach(ev => cx.addEventListener(ev, () => { if (segurando) { segurando = false; pausar(false); } }));
                        window.dvgIr = (d) => { if (atual === P.length - 1 && d > 0) { atual = 0; try { localStorage.setItem('dvgPasso', 0); } catch (e) {} return dvgFechar(); } atual = Math.max(0, Math.min(P.length - 1, atual + d)); desenhar(); el('dvgPasso').scrollIntoView({ block: 'nearest' }); };
                        document.addEventListener('keydown', (e) => { if (e.key === 'Escape') dvgFechar(); });
                        if (!n && new URLSearchParams(location.search).has('passo')) dvgAbrir();
                    })();
                </script>
                @php $dvAdmin = Auth::user()->hasRole('Admin'); @endphp
                @if ($website_settings->useful_links_enabled && ($useful_links_dashboard->count() || $dvAdmin))
                    <style>
                        .dvk { margin-bottom: 28px; }
                        .dvk-cab { display: flex; align-items: center; gap: 10px; margin: 0 2px 10px; }
                        .dvk-cab > span { flex: 1; min-width: 0; }
                        .dvk-cab b { display: block; font-size: 1.05rem; font-weight: 900; color: #fff; text-shadow: 0 2px 10px rgba(0, 0, 0, .8); }
                        .dvk-cab small { display: block; font-size: .76rem; color: #d8c7f5; text-shadow: 0 1px 6px rgba(0, 0, 0, .9); }
                        .dvk-add { flex: none; display: inline-flex; align-items: center; gap: 5px; padding: 7px 12px; border-radius: 99px; font-size: .74rem; font-weight: 900; color: #fff !important;
                            text-decoration: none !important; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 4px 14px rgba(168, 85, 247, .4); }
                        .dvk-add svg { width: 14px; height: 14px; }
                        .dvk-lista { display: grid; gap: 9px; }
                        .dvk-it { position: relative; border-radius: 17px; overflow: hidden; background: rgba(18, 8, 34, .78); border: 1px solid rgba(192, 132, 252, .24); }
                        .dvk-lk { display: flex; align-items: flex-start; gap: 12px; padding: 12px; color: #fff !important; text-decoration: none !important; }
                        .dvk-ico { flex: none; width: 44px; height: 44px; border-radius: 13px; display: grid; place-items: center; font-size: 19px; color: #f5d0fe;
                            background: linear-gradient(135deg, rgba(168, 85, 247, .35), rgba(192, 38, 211, .2)); border: 1px solid rgba(232, 121, 249, .4); }
                        .dvk-txt { flex: 1; min-width: 0; padding-top: 2px; }
                        .dvk-ir { margin-top: 7px; }
                        .dvk-txt b { display: block; font-size: .95rem; font-weight: 900; line-height: 1.25; }
                        .dvk-desc { font-size: .76rem; line-height: 1.4; color: #b9a6dd; }
                        .dvk-desc p { margin: 0; }
                        .dvk-desc img, .dvk-desc video { display: block; width: 100%; max-height: 170px; object-fit: cover; margin-top: 9px; border-radius: 12px; border: 1px solid rgba(192, 132, 252, .25); }
                        .dvk-ir { flex: none; width: 30px; height: 30px; border-radius: 10px; display: grid; place-items: center; color: #e879f9; background: rgba(232, 121, 249, .12); }
                        .dvk-ir svg { width: 16px; height: 16px; }
                        .dvk-ed { position: absolute; top: 8px; right: 8px; z-index: 2; display: grid; place-items: center; width: 26px; height: 26px; border-radius: 8px;
                            color: #fde68a !important; background: rgba(0, 0, 0, .55); border: 1px solid rgba(250, 204, 21, .4); }
                        .dvk-ed svg { width: 13px; height: 13px; }
                        .dvk-it:has(.dvk-ed) .dvk-ir { margin-right: 26px; }
                        .dvk-vazio { padding: 16px; border-radius: 16px; text-align: center; font-size: .8rem; line-height: 1.5; color: #b9a6dd; border: 1.5px dashed rgba(232, 121, 249, .4); }
                        .dvk-vazio b { color: #fff; }
                    </style>
                    @if (false)
                    <div id="dvkSecao" class="dvk">
                        <div class="dvk-cab">
                            <span><b>Canais e novidades</b><small>Grupo, canal, vídeos e avisos da DVCLhost</small></span>
                            @if ($dvAdmin)
                                <a class="dvk-add" href="{{ route('admin.usefullinks.create') }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.6" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg>Adicionar</a>
                            @endif
                        </div>
                        @if ($useful_links_dashboard->count())
                            <div class="dvk-lista">
                                @foreach ($useful_links_dashboard as $useful_link)
                                    <div class="dvk-it">
                                        @if ($dvAdmin)
                                            <a class="dvk-ed" title="Editar" href="{{ route('admin.usefullinks.edit', $useful_link->id) }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/></svg></a>
                                        @endif
                                        <a class="dvk-lk" target="_blank" rel="noopener" href="{{ $useful_link->link }}">
                                            <span class="dvk-ico"><i class="{{ $useful_link->icon ?: 'fas fa-link' }}"></i></span>
                                            <span class="dvk-txt"><b>{{ $useful_link->title }}</b><span class="dvk-desc">{!! $useful_link->description !!}</span></span>
                                            <span class="dvk-ir"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M7 17 17 7M8 7h9v9"/></svg></span>
                                        </a>
                                    </div>
                                @endforeach
                            </div>
                        @else
                            <div class="dvk-vazio">Só você vê isso. Toque em <b>Adicionar</b> pra colocar o canal do WhatsApp, o grupo, um vídeo tutorial ou um GIF. Marque <b>dashboard</b> em "Posição" pra aparecer aqui.</div>
                        @endif
                    </div>
                    @endif
                @endif
            </div>

            <div class="col-md-6">
                @if ($referral_settings->enabled)
                    <!--PartnerDiscount::getDiscount()--->
                    <div class="card card-default">
                        <div class="card-header">
                            <h3 class="card-title">
                                <i class="mr-2 fas fa-handshake"></i>
                                {{ __('Partner program') }}
                            </h3>
                        </div>
                        <!-- /.card-header -->
                        <div class="py-0 pb-2 card-body">
                            @if (Auth::user()->can("user.referral"))
                                <div class="row justify-content-between">
                                    <div class="mt-3 col-12 col-md">
                                        <span class="badge badge-success w-100" style="font-size: 14px">
                                            <i class="mr-2 fa fa-user-check"></i>
                                            {{ __('Your referral URL') }}:
                                            <span onmouseover="hoverIn()" onmouseout="hoverOut()" onclick="onClickCopy()"
                                                id="RefLink" style="cursor: pointer;">
                                                {{ __('Click to copy') }}
                                            </span>
                                        </span>
                                    </div>
                                    <div class="mt-3 col-12 col-md">
                                        <span class="badge badge-info w-100" style="font-size: 14px">{{ __('Number of referred
                                            users:') }}
                                            {{ $numberOfReferrals }}</span>
                                    </div>
                                </div>
                                @if ($partnerDiscount)
                                    <hr style="width: 100%; height:1px; border-width:0; background-color:#6c757d; margin-bottom: 0px">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                <th>{{ __('Your discount') }}</th>
                                                <th>{{ __('Discount for your new users') }}</th>
                                                <th>{{ __('Reward per registered user') }}</th>
                                                <th>{{ __('New user payment commision') }}</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                <td>{{ $partnerDiscount->partner_discount }}%</td>
                                                <td>{{ $partnerDiscount->registered_user_discount }}%</td>
                                                <td>{{ Currency::formatForDisplay($referral_settings->reward) }}
                                                    {{ $general_settings->credits_display_name }}</td>
                                                <td>{{ $partnerDiscount->referral_system_commission == -1 ?
                                                    $referral_settings->percentage : $partnerDiscount->referral_system_commission
                                                    }}%
                                                </td>
                                            </tr>
                                        </tbody>
                                    </table>
                                    <hr style="width: 100%; height:1px; border-width:0; background-color:#6c757d; margin-top: 0px">
                                @else
                                    <hr style="width: 100%; height:1px; border-width:0; background-color:#6c757d; margin-bottom: 0px">
                                    <table class="table">
                                        <thead>
                                            <tr>
                                                @if(in_array($referral_settings->mode, ["sign-up","both"]))<th>{{ __('Reward per
                                                    registered user') }}</th> @endif
                                                @if(in_array($referral_settings->mode, ["commission","both"]))<th>{{ __('New user
                                                    payment commision') }}</th> @endif
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <tr>
                                                @if(in_array($referral_settings->mode, ["sign-up","both"]))<td>
                                                    {{ Currency::formatForDisplay($referral_settings->reward) }} {{ $general_settings->credits_display_name }}</td>
                                                @endif
                                                @if(in_array($referral_settings->mode, ["commission","both"]))<td>{{
                                                    $referral_settings->percentage }}%</td> @endif
                                            </tr>
                                        </tbody>
                                    </table>
                                    <hr style="width: 100%; height:1px; border-width:0; background-color:#6c757d; margin-top: 0px">
                                @endif
                            @else
                                <span class="badge badge-warning">
                                    <i class="mr-2 fa fa-user-check"></i>
                                    {{ __('Make a purchase to reveal your referral-URL') }}
                                </span>
                            @endif
                        </div>
                        <!-- /.card-body -->
                    </div>
                @endif
                <!-- /.card -->
                @php
                    $dvLogs = Auth::user()->actions()->orderBy('created_at', 'desc')->take(15)->get();
                    $dvTipo = ['Server' => 'Servidor', 'User' => 'Conta', 'Payment' => 'Pagamento', 'Voucher' => 'Vale', 'Ticket' => 'Ticket', 'Coupon' => 'Cupom', 'ShopProduct' => 'Pacote'];
                    $dvAtividade = function ($log) use ($dvTipo) {
                        $p = json_decode($log->properties, true) ?: [];
                        $novo = $p['attributes'] ?? []; $velho = $p['old'] ?? [];
                        $cls = class_basename((string) $log->subject_type);
                        $tipo = $dvTipo[$cls] ?? $cls;
                        $nome = $novo['name'] ?? $velho['name'] ?? ($novo['code'] ?? null);
                        $d = $log->description;
                        $cor = '#c084fc'; $ico = 'pen';
                        if (str_starts_with($d, 'created')) { $txt = $cls === 'Server' ? 'Servidor criado' : "$tipo criado"; $cor = '#4ade80'; $ico = 'plus'; }
                        elseif (str_starts_with($d, 'deleted')) { $txt = $cls === 'Server' ? 'Servidor apagado' : "$tipo apagado"; $cor = '#f87171'; $ico = 'x'; }
                        elseif (str_starts_with($d, 'redeemed')) { $txt = 'Código resgatado'; $cor = '#facc15'; $ico = 'coin'; }
                        elseif (str_starts_with($d, 'gained')) { $txt = 'Ganhou DVCLcoins'; $cor = '#facc15'; $ico = 'coin'; }
                        else {
                            $txt = "$tipo atualizado"; $cor = '#38bdf8';
                            if (($novo['status'] ?? null) === 'active' && ($velho['status'] ?? null) === 'provisioning') { $txt = 'Servidor ficou pronto'; $cor = '#4ade80'; $ico = 'check'; }
                            elseif (array_key_exists('suspended', $novo) && $novo['suspended']) { $txt = 'Servidor suspenso'; $cor = '#fb923c'; $ico = 'pause'; }
                            elseif (array_key_exists('suspended', $novo) && !$novo['suspended'] && $cls === 'Server') { $txt = 'Servidor reativado'; $cor = '#4ade80'; $ico = 'check'; }
                            elseif ($cls === 'User' && array_key_exists('credits', $novo)) { $txt = 'Saldo atualizado'; $cor = '#facc15'; $ico = 'coin'; }
                        }
                        return compact('txt', 'nome', 'cor', 'ico');
                    };
                    $dvIcoAt = [
                        'plus' => '<path d="M12 5v14M5 12h14"/>', 'x' => '<path d="M6 6l12 12M18 6 6 18"/>', 'pen' => '<path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/>',
                        'coin' => '<circle cx="12" cy="12" r="8"/><path d="M12 8v8M9.5 10h4a1.5 1.5 0 0 1 0 3h-3a1.5 1.5 0 0 0 0 3h4"/>', 'check' => '<path d="M5 12.5l4.5 4.5L19 7.5"/>', 'pause' => '<path d="M9 6v12M15 6v12"/>',
                    ];
                @endphp
                <style>
                    .dva { margin-bottom: 18px; padding: 14px 14px 8px; border-radius: 20px; background: rgba(14, 6, 28, .8); border: 1px solid rgba(192, 132, 252, .26); }
                    .dva-cab { display: flex; align-items: center; gap: 9px; margin-bottom: 8px; }
                    .dva-cab b { font-size: 1.02rem; font-weight: 900; color: #fff; }
                    .dva-cab small { margin-left: auto; font-size: .7rem; color: #a993cf; }
                    .dva-cab svg { width: 19px; height: 19px; color: #e879f9; }
                    .dva-lista { position: relative; }
                    .dva-it { position: relative; display: flex; align-items: center; gap: 10px; padding: 8px 0; }
                    .dva-it + .dva-it { border-top: 1px solid rgba(192, 132, 252, .1); }
                    .dva-ico { flex: none; width: 30px; height: 30px; border-radius: 10px; display: grid; place-items: center; color: var(--c);
                        background: color-mix(in srgb, var(--c) 15%, transparent); border: 1px solid color-mix(in srgb, var(--c) 40%, transparent); }
                    .dva-ico svg { width: 15px; height: 15px; }
                    .dva-txt { flex: 1; min-width: 0; font-size: .85rem; font-weight: 800; color: #f3e8ff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
                    .dva-txt span { font-weight: 600; color: #b9a6dd; }
                    .dva-t { flex: none; font-size: .7rem; font-weight: 700; color: #a993cf; }
                    .dva-mais summary { list-style: none; cursor: pointer; padding: 9px 0 6px; text-align: center; font-size: .76rem; font-weight: 800; color: #e9d5ff; border-top: 1px solid rgba(192, 132, 252, .1); }
                    .dva-mais summary::-webkit-details-marker { display: none; }
                    .dva-mais[open] summary { display: none; }
                    .dva-vazio { padding: 10px 0 12px; font-size: .8rem; color: #a993cf; }
                    /* ===== Modelo 2: canais em cartões pra arrastar + atividades em pílulas ===== */
                    .dvk-cab b, .dva-cab b { font-style: italic; font-weight: 900; font-size: 19px !important;
                        background: linear-gradient(180deg, #fff 0%, #f3e8ff 45%, #a78bfa 55%, #fff 100%); -webkit-background-clip: text; background-clip: text; color: transparent !important;
                        filter: drop-shadow(0 2px 0 rgba(60, 10, 90, .9)) drop-shadow(0 0 8px rgba(192, 132, 252, .4)); text-shadow: none !important; }
                    .dvk-cab small { font-style: italic; }
                    .dvk-lista { display: flex !important; gap: 8px !important; overflow-x: auto; scroll-snap-type: x mandatory; padding-bottom: 4px; scrollbar-width: none; }
                    .dvk-lista::-webkit-scrollbar { display: none; }
                    .dvk-it { flex: none; width: 168px; scroll-snap-align: start; border-radius: 15px !important; --a: #a78bfa;
                        background: linear-gradient(160deg, color-mix(in srgb, var(--a) 35%, transparent), rgba(14, 6, 28, .7)) !important;
                        border: 1.5px solid color-mix(in srgb, var(--a) 55%, transparent) !important; backdrop-filter: blur(6px); }
                    .dvk-it:nth-child(4n+2) { --a: #4ade80; } .dvk-it:nth-child(4n+3) { --a: #f87171; } .dvk-it:nth-child(4n+4) { --a: #38bdf8; }
                    .dvk-lk { flex-direction: column; gap: 7px !important; padding: 10px !important; height: 100%; }
                    .dvk-ico { width: 32px !important; height: 32px !important; border-radius: 10px !important; font-size: 15px !important; color: #fff !important;
                        background: rgba(0, 0, 0, .3) !important; border: 0 !important; }
                    .dvk-txt { padding: 0 !important; }
                    .dvk-txt b { font-style: italic; font-size: 14px !important; }
                    .dvk-desc { display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; overflow: hidden; font-style: italic; font-size: 11px !important; color: #e9d5ff !important; }
                    .dvk-desc img, .dvk-desc video { max-height: 80px !important; margin-top: 6px !important; }
                    .dvk-ir { position: absolute; top: 10px; right: 10px; width: auto !important; height: auto !important; margin: 0 !important; background: none !important; color: var(--a) !important; }
                    .dvk-it:has(.dvk-ed) .dvk-ir { margin-right: 0 !important; right: 42px; }
                    .dva { padding: 0 !important; background: none !important; border: 0 !important; }
                    .dva-cab small { font-style: italic; }
                    .dva-lista { display: flex; flex-wrap: wrap; gap: 6px; }
                    .dva-it { gap: 6px !important; padding: 4px 10px 4px 4px !important; border-radius: 999px; max-width: 100%;
                        background: rgba(14, 6, 28, .65); backdrop-filter: blur(6px); border: 1px solid color-mix(in srgb, var(--c) 55%, transparent) !important; }
                    .dva-it + .dva-it { border-top: 1px solid color-mix(in srgb, var(--c) 55%, transparent) !important; }
                    .dva-ico { width: 22px !important; height: 22px !important; border-radius: 50% !important; }
                    .dva-ico svg { width: 11px !important; height: 11px !important; }
                    .dva-txt { flex: 0 1 auto !important; font-style: italic; font-weight: 900 !important; font-size: 11.5px !important; }
                    .dva-txt span { color: #c084fc !important; }
                    .dva-t { font-style: italic; font-size: 10px !important; }
                    .dva-mais { width: 100%; }
                    .dva-mais summary { border: 0 !important; text-align: left !important; padding: 8px 2px 0 !important; font-style: italic; color: #e879f9 !important; }
                    .dva-mais[open] .dva-lista { margin-top: 6px; }
                
    /* ===== Painel no modelo da foto (vidro transparente) ===== */
    .dvb, .dvhx-box, .dva { background: rgba(18, 8, 36, .42) !important; backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px);
        border: 1px solid rgba(168, 85, 247, .45) !important; border-radius: 18px !important; }
    .dvb { display: flex; align-items: center; gap: 14px; padding: 14px 14px !important; }
    .dvb-av { flex: none; width: 54px; height: 54px; border-radius: 50%; display: grid; place-items: center; color: #fff; background: #7c3aed; box-shadow: 0 0 18px rgba(124, 58, 237, .5); }
    .dvb-av svg { width: 30px; height: 30px; }
    .dvb-meio { flex: 1; min-width: 0; }
    .dvb-oi { font-style: normal !important; font-weight: 600 !important; color: #fff !important; }
    .dvb-nome { font-style: normal !important; font-size: 18px !important; text-transform: uppercase; background: none !important; color: #fff !important; -webkit-text-fill-color: #fff; filter: none !important; }
    .dvb-tx { font-style: normal !important; font-weight: 500 !important; font-size: 13px !important; color: #fff !important; margin-top: 4px !important; }
    .dvb-tx b.v { color: #5eead4 !important; font-weight: 600; } .dvb-tx b.r { color: #fff !important; font-weight: 500; } .dvb-tx b.a { color: #facc15 !important; font-weight: 600; }
    .dvb-coroa { flex: none; align-self: stretch; display: grid; place-items: center; padding-left: 14px; border-left: 1px solid rgba(168, 85, 247, .45); color: #9333ea; }
    .dvb-coroa svg { width: 44px; height: 44px; filter: drop-shadow(0 0 8px rgba(147, 51, 234, .6)); }
    .dvx-criar { border-radius: 16px !important; background: linear-gradient(90deg, rgba(124, 58, 237, .9), rgba(147, 51, 234, .82)) !important; box-shadow: 0 0 18px rgba(124, 58, 237, .45) !important; }
    .dvx-hex { clip-path: none !important; background: none !important; width: 40px !important; }
    .dvx-hex svg { width: 32px !important; height: 32px !important; }
    .dvx-criar-tx b { font-style: normal !important; font-size: 19px !important; }
    .dvx-criar-tx small { font-style: normal !important; color: #ede9fe !important; }
    .dvx-ir { width: 38px !important; height: 38px !important; border-radius: 12px !important; background: rgba(255, 255, 255, .15) !important; color: #fff !important; }
    .dvx-apps { grid-template-columns: repeat(auto-fit, minmax(90px, 1fr)) !important; gap: 10px !important; margin-top: 16px !important; }
    .dvx-app { padding: 12px 6px 10px; border-radius: 16px; background: rgba(18, 8, 36, .42); backdrop-filter: blur(10px); -webkit-backdrop-filter: blur(10px);
        border: 1px solid rgba(168, 85, 247, .35); }
    .dvx-ic { width: 50px !important; height: 44px !important; border-radius: 13px !important; box-shadow: none !important; }
    .dvx-app b { font-style: normal !important; font-size: 14px !important; font-weight: 700 !important; }
    .dvhx-box { padding: 14px; margin: 0 0 24px; }
    .dvhx-tit { display: flex; align-items: center; gap: 8px; margin: 0 0 12px !important; background: none !important; filter: none !important; -webkit-text-fill-color: initial; color: #a855f7 !important; font-style: normal !important; }
    .dvhx-tit svg { width: 22px; height: 22px; color: #a855f7; }
    .dvhx-tit b { font-size: 19px; font-weight: 800; color: #a855f7; }
    .dvhx-tit small { margin-left: auto; font-size: 11.5px; font-weight: 500; color: #ddd6fe; }
    .dvhx { display: grid !important; grid-template-columns: repeat(3, 1fr); gap: 9px !important; overflow: visible !important; margin: 0 !important; padding: 0 !important; }
    .dvhx-it { width: auto !important; padding: 12px 6px 10px !important; border-radius: 14px !important; background: rgba(18, 8, 36, .42) !important;
        border: 1px solid rgba(168, 85, 247, .4) !important; gap: 6px !important; }
    .dvhx-h, .dvhx-in { clip-path: none !important; width: auto !important; height: auto !important; background: none !important; filter: none !important; }
    .dvhx-in { color: #a855f7 !important; font-size: 22px !important; }
    .dvhx-in svg { width: 24px !important; height: 24px !important; }
    .dvhx-it b { font-style: normal !important; font-weight: 500 !important; font-size: 13px !important; max-width: none !important; }
    .dvhx-it .dvc-n { top: 6px !important; right: 10px !important; }
    .dvhx-ed { top: 5px !important; right: 5px !important; }
    .dva { padding: 14px !important; }
    .dva-cab b { font-style: normal !important; background: none !important; -webkit-text-fill-color: #a855f7; color: #a855f7 !important; filter: none !important; font-weight: 800 !important; }
    .dva-cab svg { color: #a855f7 !important; }
    .dva-cab small { font-style: normal !important; color: #c084fc !important; }
    .dva-lista { display: block !important; }
    .dva-it { padding: 8px 10px !important; margin-top: 6px; border-radius: 12px !important; background: rgba(10, 4, 22, .4) !important;
        border: 1px solid rgba(168, 85, 247, .22) !important; }
    .dva-it + .dva-it { border-top: 1px solid rgba(168, 85, 247, .22) !important; }
    .dva-ico { width: 30px !important; height: 30px !important; }
    .dva-ico svg { width: 15px !important; height: 15px !important; }
    .dva-txt { flex: 1 1 auto !important; font-style: normal !important; font-weight: 500 !important; font-size: 13px !important; color: #fff !important; }
    .dva-txt span { color: #c084fc !important; }
    .dva-t { font-style: italic !important; color: #c4b5fd !important; }
    .dva-mais summary { font-style: normal !important; color: #a855f7 !important; font-weight: 700 !important; }

    .dvhx-natal .dvhx-in { color: #94a3b8 !important; }
    .dvhx-natal.on { border-color: rgba(34, 197, 94, .7) !important; background: linear-gradient(135deg, rgba(185, 28, 28, .3), rgba(21, 128, 61, .3)) !important; }
    .dvhx-natal.on .dvhx-in { color: #22c55e !important; filter: drop-shadow(0 0 6px #22c55e); }
    .dvhx-natal b { font-size: 12px !important; }
</style>
                <div class="dva">
                    <div class="dva-cab"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 12a9 9 0 1 0 3-6.7L3 8"/><path d="M3 3v5h5M12 7v5l3 2"/></svg><b>Atividades recentes</b><small>só você vê</small></div>
                    @if ($dvLogs->isEmpty())
                        <div class="dva-vazio">Nada por aqui ainda. Quando você criar um servidor ou comprar DVCLcoins, aparece aqui.</div>
                    @else
                        @php $dvRender = function ($log) use ($dvAtividade, $dvIcoAt) { $a = $dvAtividade($log);
                            return '<div class="dva-it" style="--c:' . $a['cor'] . '"><span class="dva-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round">' . $dvIcoAt[$a['ico']] . '</svg></span>'
                                . '<span class="dva-txt">' . e($a['txt']) . ($a['nome'] ? ' <span>• ' . e($a['nome']) . '</span>' : '') . '</span>'
                                . '<span class="dva-t">' . e($log->created_at->locale('pt_BR')->diffForHumans(null, \Carbon\CarbonInterface::DIFF_RELATIVE_TO_NOW, true)) . '</span></div>'; }; @endphp
                        <div class="dva-lista">
                            @foreach ($dvLogs->take(5) as $log){!! $dvRender($log) !!}@endforeach
                        </div>
                        @if ($dvLogs->count() > 5)
                            <details class="dva-mais">
                                <summary>Ver mais {{ $dvLogs->count() - 5 }}</summary>
                                <div class="dva-lista">@foreach ($dvLogs->slice(5) as $log){!! $dvRender($log) !!}@endforeach</div>
                            </details>
                        @endif
                    @endif
                </div>
            </div>
            <!-- /.card -->
        </div>
    </div>
</section>
<!-- END CONTENT -->
<script>
    var originalText = document.getElementById('RefLink').innerText;
        var link = "<?php echo route('register') . '?ref=' . Auth::user()->referral_code; ?>";
        var timeoutID;

        function hoverIn() {
            document.getElementById('RefLink').innerText = link;
            timeoutID = setTimeout(function() {
                document.getElementById('RefLink').innerText = originalText;
            }, 2000);
        }

        function hoverOut() {
            document.getElementById('RefLink').innerText = originalText;
            clearTimeout(timeoutID);
        }

        function onClickCopy() {
            if (navigator.clipboard) {
                navigator.clipboard.writeText(link).then(() => {
                    Swal.fire({
                        icon: 'success',
                        title: '{{ __('URL copied to clipboard') }}',
                        position: 'top-middle',
                        showConfirmButton: false,
                        background: '#343a40',
                        toast: false,
                        timer: 1000,
                        timerProgressBar: true,
                        didOpen: (toast) => {
                            toast.addEventListener('mouseenter', Swal.stopTimer)
                            toast.addEventListener('mouseleave', Swal.resumeTimer)
                            toast.addEventListener('click', () => Swal.close())
                        }
                    })
                })
            } else {
                console.log('Browser Not compatible')
            }
        }
</script>
@endsection
FIMDVCL
mkdir -p "$(dirname "$L/themes/DVCL/views/admin/users/index.blade.php")"
cat > "$L/themes/DVCL/views/admin/users/index.blade.php" <<'FIMDVCL'
@extends('layouts.main')

@section('content')
@php
    $dvQ = trim((string) request('q', ''));
    $dvBase = \App\Models\User::query()->with('roles')->withCount('servers');
    if ($dvQ !== '') {
        $dvBase->where(fn ($w) => $w->where('name', 'like', "%{$dvQ}%")->orWhere('email', 'like', "%{$dvQ}%"));
    }
    $dvUsers = $dvBase->orderBy('id')->paginate(30)->withQueryString();
    $dvDono = (int) \App\Models\User::query()->orderBy('id')->value('id');
    $dvTot = [
        'todos' => \App\Models\User::count(),
        'comServ' => \App\Models\User::has('servers')->count(),
        'susp' => \App\Models\User::where('suspended', true)->count(),
    ];
    $dvPapel = function ($u) use ($dvDono) {
        $r = $u->roles->first(); $n = $r->name ?? 'User';
        $nomes = ['Admin' => $u->id === $dvDono ? 'Dono' : 'Admin', 'Support-Team' => 'Suporte', 'Client' => 'Cliente', 'User' => 'Usuário'];
        $cores = ['Admin' => '#e879f9', 'Support-Team' => '#38bdf8', 'Client' => '#4ade80', 'User' => '#a5b4fc'];
        return [$nomes[$n] ?? $n, $cores[$n] ?? ($r->color ?? '#a5b4fc')];
    };
    $dvCor = function ($s) { $h = 0; foreach (str_split((string) $s) as $c) { $h = ($h * 31 + ord($c)) % 360; } return 250 + ($h % 90); };
@endphp
<style>
    .dvu, .dvu * { box-sizing: border-box; }
    .dvu { --l: #e9d5ff; --l2: #b9a6dd; }
    .dvu-card { border-radius: 20px; padding: 16px; margin-bottom: 14px; background: rgba(14, 6, 28, .82); border: 1px solid rgba(192, 132, 252, .28); box-shadow: 0 10px 30px rgba(0, 0, 0, .35); }
    .dvu-topo { display: flex; align-items: center; gap: 12px; margin-bottom: 14px; }
    .dvu-topo-ico { flex: none; width: 44px; height: 44px; border-radius: 13px; display: grid; place-items: center; color: #fff; background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 6px 18px rgba(168, 85, 247, .45); }
    .dvu-topo-ico svg { width: 22px; height: 22px; }
    .dvu-topo > div:not(.dvu-topo-ico) { flex: 1; min-width: 0; }
    .dvu-topo h2 { margin: 0; font-size: 1.15rem; font-weight: 900; color: #fff; }
    .dvu-topo p { margin: 2px 0 0; font-size: .78rem; color: var(--l2); }
    .dvu-not { flex: none; display: inline-flex; align-items: center; gap: 6px; padding: 8px 12px; border-radius: 12px; font-size: .78rem; font-weight: 900; color: #fff !important; text-decoration: none !important;
        background: linear-gradient(135deg, #7c3aed, #c026d3); box-shadow: 0 4px 14px rgba(168, 85, 247, .4); }
    .dvu-not svg { width: 15px; height: 15px; }
    .dvu-nums { display: grid; grid-template-columns: repeat(3, 1fr); gap: 8px; margin-bottom: 12px; }
    .dvu-num { padding: 10px; border-radius: 14px; text-align: center; background: rgba(20, 8, 40, .8); border: 1px solid rgba(192, 132, 252, .2); }
    .dvu-num b { display: block; font-size: 1.25rem; font-weight: 900; color: var(--c, #fff); line-height: 1.1; }
    .dvu-num small { display: block; margin-top: 2px; font-size: .66rem; font-weight: 800; letter-spacing: .4px; color: var(--l2); text-transform: uppercase; }
    .dvu-busca { position: relative; }
    .dvu-busca svg { position: absolute; left: 13px; top: 50%; width: 17px; height: 17px; transform: translateY(-50%); color: #c084fc; }
    .dvu-busca input { width: 100%; height: 44px; padding: 0 13px 0 40px; border-radius: 12px; font-size: 14px; color: #fff; background: rgba(0, 0, 0, .45); border: 1.5px solid rgba(192, 132, 252, .3); outline: none; }
    .dvu-busca input:focus { border-color: #e879f9; }
    .dvu-busca input::placeholder { color: #7c6a9c; }

    .dvu-lista { display: grid; gap: 10px; }
    @media (min-width: 992px) { .dvu-lista { grid-template-columns: repeat(2, 1fr); } }
    .dvu-it { position: relative; padding: 13px; border-radius: 18px; background: rgba(18, 8, 34, .82); border: 1px solid rgba(192, 132, 252, .22); overflow: hidden; }
    .dvu-it::before { content: ""; position: absolute; left: 0; top: 0; bottom: 0; width: 4px; background: var(--rc); }
    .dvu-it.susp { border-color: rgba(248, 113, 113, .45); }
    .dvu-cab { display: flex; align-items: center; gap: 11px; }
    .dvu-av { flex: none; width: 46px; height: 46px; border-radius: 14px; display: grid; place-items: center; font-size: 1.2rem; font-weight: 900; color: #fff;
        background: linear-gradient(135deg, hsl(var(--h) 85% 62%), hsl(calc(var(--h) + 40) 80% 45%)); box-shadow: 0 4px 14px hsla(var(--h), 80%, 55%, .4); }
    .dvu-nome { flex: 1; min-width: 0; }
    .dvu-nome b { display: block; font-size: .98rem; font-weight: 900; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvu-nome span { display: block; font-size: .74rem; color: var(--l2); white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvu-papel { flex: none; padding: 3px 9px; border-radius: 99px; font-size: .66rem; font-weight: 900; letter-spacing: .5px; color: var(--rc);
        background: color-mix(in srgb, var(--rc) 14%, transparent); border: 1px solid color-mix(in srgb, var(--rc) 45%, transparent); }
    .dvu-dados { display: grid; grid-template-columns: 1.6fr 1fr .95fr; gap: 6px; margin: 11px 0 10px; }
    .dvu-d { padding: 7px 8px; border-radius: 11px; background: rgba(0, 0, 0, .3); border: 1px solid rgba(192, 132, 252, .12); min-width: 0; }
    .dvu-d small { display: block; font-size: .6rem; font-weight: 800; letter-spacing: .5px; color: #8e7bb5; text-transform: uppercase; }
    .dvu-d b { display: block; font-size: .78rem; letter-spacing: -.1px; font-weight: 800; color: #fff; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
    .dvu-d b.ouro { color: #fde68a; }
    .dvu-alerta { display: inline-block; margin: 0 0 9px; padding: 2px 9px; border-radius: 99px; font-size: .66rem; font-weight: 900; color: #fecaca; background: rgba(239, 68, 68, .15); border: 1px solid rgba(248, 113, 113, .45); }
    .dvu-bts { display: flex; gap: 6px; }
    .dvu-bts > * { flex: 1; }
    .dvu-bt { display: inline-flex; align-items: center; justify-content: center; gap: 5px; width: 100%; height: 36px; padding: 0 6px; border-radius: 11px; font-size: .74rem; font-weight: 800; cursor: pointer;
        color: #fff !important; text-decoration: none !important; border: 1px solid rgba(255, 255, 255, .14); background: rgba(168, 85, 247, .22); }
    .dvu-bt svg { width: 14px; height: 14px; flex: none; }
    .dvu-bt.ve { background: rgba(56, 189, 248, .16); border-color: rgba(56, 189, 248, .35); }
    .dvu-bt.x { background: rgba(239, 68, 68, .16); border-color: rgba(248, 113, 113, .4); color: #fecaca !important; }
    .dvu-bt.ok { background: rgba(34, 197, 94, .16); border-color: rgba(74, 222, 128, .4); color: #bbf7d0 !important; }
    .dvu-vazio { padding: 22px 10px; text-align: center; font-size: .85rem; color: var(--l2); border: 1.5px dashed rgba(192, 132, 252, .25); border-radius: 16px; }
    .dvu-pag { display: flex; justify-content: center; margin-top: 12px; }
    .dvu-pag .pagination { margin: 0; }
</style>

<section class="content-header">
    <div class="container-fluid">
        <div class="mb-2 row">
            <div class="col-sm-6"><h1>Usuários</h1></div>
            <div class="col-sm-6">
                <ol class="breadcrumb float-sm-right">
                    <li class="breadcrumb-item"><a href="{{ route('home') }}">Painel</a></li>
                    <li class="breadcrumb-item"><a class="text-muted" href="{{ route('admin.users.index') }}">Usuários</a></li>
                </ol>
            </div>
        </div>
    </div>
</section>

<section class="content dvu">
    <div class="container-fluid">
        <div class="dvu-card">
            <div class="dvu-topo">
                <div class="dvu-topo-ico"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
                <div><h2>Usuários</h2><p>Todo mundo que tem conta na DVCLhost</p></div>
                <a class="dvu-not" href="{{ route('admin.users.notifications.index') }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M22 3 2 10.5l7.5 3L12.5 21 22 3Z"/></svg>Avisar</a>
            </div>
            <div class="dvu-nums">
                <div class="dvu-num"><b>{{ $dvTot['todos'] }}</b><small>Contas</small></div>
                <div class="dvu-num" style="--c:#4ade80"><b>{{ $dvTot['comServ'] }}</b><small>Com servidor</small></div>
                <div class="dvu-num" style="--c:{{ $dvTot['susp'] ? '#f87171' : '#fff' }}"><b>{{ $dvTot['susp'] }}</b><small>Suspensos</small></div>
            </div>
            <form class="dvu-busca" method="get" action="{{ route('admin.users.index') }}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"><circle cx="11" cy="11" r="7"/><path d="m20 20-3.5-3.5"/></svg>
                <input name="q" value="{{ $dvQ }}" placeholder="Procurar por nome ou e-mail" autocomplete="off" enterkeyhint="search">
            </form>
        </div>

        @if ($dvUsers->isEmpty())
            <div class="dvu-vazio">{{ $dvQ !== '' ? 'Ninguém encontrado com "' . $dvQ . '".' : 'Nenhum usuário ainda.' }}</div>
        @else
            <div class="dvu-lista">
                @foreach ($dvUsers as $u)
                    @php [$papel, $rc] = $dvPapel($u); $ini = mb_strtoupper(mb_substr(preg_replace('/[^\p{L}\p{N}]/u', '', $u->name), 0, 1)) ?: '?'; @endphp
                    <div class="dvu-it {{ $u->suspended ? 'susp' : '' }}" style="--rc: {{ $rc }}">
                        <div class="dvu-cab">
                            <div class="dvu-av" style="--h: {{ $dvCor($u->name) }}">{{ $ini }}</div>
                            <div class="dvu-nome"><b>{{ $u->name }}</b><span>{{ $u->email }}</span></div>
                            <span class="dvu-papel">{{ $papel }}</span>
                        </div>
                        <div class="dvu-dados">
                            <div class="dvu-d"><small>Saldo</small><b class="ouro">{{ \App\Facades\Currency::formatForDisplay($u->credits) }}</b></div>
                            <div class="dvu-d"><small>Servidores</small><b>{{ $u->servers_count }} / {{ $u->server_limit }}</b></div>
                            <div class="dvu-d"><small>Desde</small><b>{{ optional($u->created_at)->format('d/m/y') }}</b></div>
                        </div>
                        @if ($u->suspended)<span class="dvu-alerta">CONTA SUSPENSA</span>@endif
                        <div class="dvu-bts">
                            <a class="dvu-bt" href="{{ route('admin.users.edit', $u->id) }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 20h9"/><path d="M16.5 3.5a2.1 2.1 0 0 1 3 3L7 19l-4 1 1-4Z"/></svg>Editar</a>
                            <a class="dvu-bt ve" href="{{ route('admin.users.show', $u->id) }}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12Z"/><circle cx="12" cy="12" r="3"/></svg>Ver</a>
                            @if ($u->id !== Auth::id())
                                <a class="dvu-bt" href="{{ route('admin.users.loginas', $u->id) }}" title="Entrar como esse usuário"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M15 3h4a2 2 0 0 1 2 2v14a2 2 0 0 1-2 2h-4"/><path d="M10 17l5-5-5-5M15 12H3"/></svg>Entrar</a>
                                <form method="post" action="{{ route('admin.users.togglesuspend', $u->id) }}" onsubmit="return dvuSusp(this, @js($u->name), {{ $u->suspended ? 1 : 0 }})">
                                    @csrf
                                    <button class="dvu-bt {{ $u->suspended ? 'ok' : 'x' }}">@if ($u->suspended)<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round" stroke-linejoin="round"><path d="M5 12.5l4.5 4.5L19 7.5"/></svg>Reativar @else<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.4" stroke-linecap="round"><circle cx="12" cy="12" r="9"/><path d="M5.6 5.6l12.8 12.8"/></svg>Suspender @endif</button>
                                </form>
                            @endif
                        </div>
                    </div>
                @endforeach
            </div>
            @if ($dvUsers->hasPages())<div class="dvu-pag">{{ $dvUsers->links() }}</div>@endif
        @endif
    </div>
</section>

<script>
    function dvuSusp(form, nome, suspenso) {
        if (form.dataset.ok) return true;
        Swal.fire({
            title: suspenso ? 'Reativar a conta?' : 'Suspender a conta?',
            html: suspenso ? `<b>${nome}</b> volta a usar a conta e os servidores.` : `<b>${nome}</b> não consegue mais entrar e os servidores dele param.`,
            showCancelButton: true, confirmButtonText: suspenso ? 'Reativar' : 'Suspender', cancelButtonText: 'Voltar', reverseButtons: true,
        }).then(r => { if (r.isConfirmed) { form.dataset.ok = 1; form.submit(); } });
        return false;
    }
</script>
@endsection
FIMDVCL
mkdir -p "$(dirname "$L/public/dvcl-tabelas.js")"
cat > "$L/public/dvcl-tabelas.js" <<'FIMDVCL'
/* DVCLhost — todas as tabelas da loja em português e, no celular, cada linha vira uma caixinha */
(function ($) {
    if (!$ || !$.fn || !$.fn.dataTable) return;
    const PT = {
            emptyTable: 'Nada por aqui ainda', info: 'Mostrando _START_ a _END_ de _TOTAL_', infoEmpty: 'Mostrando 0 de 0',
            infoFiltered: '(filtrado de _MAX_)', lengthMenu: 'Mostrar _MENU_', loadingRecords: 'Carregando...', processing: 'Carregando...',
            search: '', searchPlaceholder: 'Pesquisar...', zeroRecords: 'Nada encontrado',
            paginate: { first: 'Primeira', last: 'Última', next: 'Próxima', previous: 'Anterior' },
            aria: { sortAscending: ': ordenar crescente', sortDescending: ': ordenar decrescente' }
    };
    $.extend(true, $.fn.dataTable.defaults, { language: PT });
    // a página pode trazer a tradução dela; a nossa sempre vence
    const MAPA = { emptyTable: 'sEmptyTable', info: 'sInfo', infoEmpty: 'sInfoEmpty', infoFiltered: 'sInfoFiltered', lengthMenu: 'sLengthMenu',
        loadingRecords: 'sLoadingRecords', processing: 'sProcessing', search: 'sSearch', searchPlaceholder: 'sSearchPlaceholder', zeroRecords: 'sZeroRecords' };
    function traduzir(s) {
        if (!s || !s.oLanguage || s._dvPt) return;
        s._dvPt = 1;
        Object.keys(MAPA).forEach(k => { s.oLanguage[MAPA[k]] = PT[k]; });
        Object.assign(s.oLanguage.oPaginate || (s.oLanguage.oPaginate = {}), { sFirst: PT.paginate.first, sLast: PT.paginate.last, sNext: PT.paginate.next, sPrevious: PT.paginate.previous });
    }
    function arrumarBusca(t) {
        const w = t && t.closest('.dataTables_wrapper'); if (!w) return;
        const lb = w.querySelector('.dataTables_filter label'), inp = lb && lb.querySelector('input');
        if (inp) { [...lb.childNodes].forEach(n => { if (n !== inp) n.remove(); }); inp.placeholder = 'Pesquisar...'; }
    }
    function rotular(t) {
        if (!t) return;
        const ths = [...t.querySelectorAll('thead th')].map(th => th.textContent.trim());
        t.classList.add('dvtb');
        t.classList.toggle('dvtb-2', ths.length <= 2);
        let tit = ths.findIndex(h => /^(nome|name|n[óo]|node|t[íi]tulo|title|usu[áa]rio|causador)$/i.test(h));
        if (tit < 0) tit = (ths[0] && !/^(id|#)$/i.test(ths[0])) ? 0 : 1;
        t.querySelectorAll('tbody tr').forEach(tr => {
            [...tr.children].forEach((td, i) => {
                td.setAttribute('data-label', td.colSpan > 1 ? '' : (ths[i] || ''));
                const vazio = !td.textContent.trim() && !td.querySelector('img, i, svg, a, button, input, span, form');
                td.classList.toggle('dvtb-vazio', vazio);
                td.classList.toggle('dvtb-acoes', !!td.querySelector('a.btn, button.btn, form .btn, .btn-group'));
                td.classList.toggle('dvtb-tit', i === tit && ths.length > 2);
            });
        });
        arrumarBusca(t);
    }
    $(document).on('preInit.dt', function (e, s) { traduzir(s); });
    $(document).on('init.dt', function (e, s) {
        traduzir(s);
        try { if (s && s.oApi && s.oApi._fnUpdateInfo) s.oApi._fnUpdateInfo(s); } catch (x) {}
        if (s && s.nTable) {
            const w = s.nTable.closest('.dataTables_wrapper');
            w && w.querySelectorAll('.paginate_button.previous a, .paginate_button.previous').forEach(a => { if (!a.children.length) a.textContent = PT.paginate.previous; });
            w && w.querySelectorAll('.paginate_button.next a, .paginate_button.next').forEach(a => { if (!a.children.length) a.textContent = PT.paginate.next; });
        }
        rotular(s && s.nTable);
    });
    // tabelas simples (sem DataTables), ex.: Visão geral e Registro de atividades
    function simples() {
        document.querySelectorAll('.content-wrapper table, .content table').forEach(t => {
            if (t.classList.contains('dataTable') || t.closest('.dataTables_wrapper') || !t.querySelector('thead th') || t.closest('.dv-sem-caixa')) return;
            rotular(t);
        });
        // Configurações: menu vira faixa de botões e cada opção vira caixinha
        const sel = document.querySelector('input[name="settings_class"]');
        const card = sel && sel.closest('.card');
        if (card) card.classList.add('dv-config');
    }
    $(function () { setTimeout(simples, 50); });
    $(document).on('draw.dt', function (e, s) { rotular(s && s.nTable); });
})(window.jQuery);

/* DVCLhost — sem emoji: cada emoji que vem do banco (avisos, links, tipos de servidor, notificações) vira um ícone desenhado em código */
(function () {
    var P = 'viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"';
    var I = {
        caixa: ['#f59e0b', '<path d="M21 8l-9-5-9 5 9 5 9-5z"/><path d="M3 8v8l9 5 9-5V8M12 13v8"/>'],
        aviao: ['#38bdf8', '<path d="M22 2 11 13"/><path d="M22 2 15 22l-4-9-9-4z"/>'],
        globo: ['#38bdf8', '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.6 2.6 3.8 5.6 3.8 9s-1.2 6.4-3.8 9c-2.6-2.6-3.8-5.6-3.8-9S9.4 5.6 12 3z"/>'],
        robo: ['#e879f9', '<rect x="4" y="8" width="16" height="12" rx="3"/><path d="M12 8V4M9 4h6"/><circle cx="9" cy="13.5" r="1.2"/><circle cx="15" cy="13.5" r="1.2"/>'],
        mega: ['#fbbf24', '<path d="M3 11v2a1 1 0 0 0 1 1h2l5 4V6L6 10H4a1 1 0 0 0-1 1z"/><path d="M15.5 8.5a5 5 0 0 1 0 7"/>'],
        fogo: ['#fb923c', '<path d="M12 2c1 3.5-1.5 5-1.5 7.5 0 1.4 1 2.5 2.3 2.5 1.6 0 2.4-1.4 2.2-3.2C17.6 10.6 19 13 19 15.5 19 19.1 15.9 22 12 22s-7-2.9-7-6.5C5 10.5 10.5 8 12 2z"/>'],
        raio: ['#facc15', '<path d="M13 2 4 14h7l-1 8 9-12h-7z"/>'],
        ok: ['#4ade80', '<circle cx="12" cy="12" r="9"/><path d="M8 12.5l2.5 2.5L16 9.5"/>'],
        x: ['#f87171', '<circle cx="12" cy="12" r="9"/><path d="M9 9l6 6M15 9l-6 6"/>'],
        alerta: ['#fbbf24', '<path d="M12 3 2 20h20z"/><path d="M12 10v4M12 17h.01"/>'],
        moeda: ['#facc15', '<ellipse cx="12" cy="7" rx="6" ry="2.6"/><path d="M6 7v10c0 1.4 2.7 2.6 6 2.6s6-1.2 6-2.6V7M6 12c0 1.4 2.7 2.6 6 2.6s6-1.2 6-2.6"/>'],
        presente: ['#4ade80', '<rect x="3" y="8" width="18" height="4" rx="1"/><path d="M12 8v13M19 12v9H5v-9M7.5 8a2.5 2.5 0 0 1 0-5C10 3 12 8 12 8s2-5 4.5-5a2.5 2.5 0 0 1 0 5"/>'],
        livro: ['#a78bfa', '<path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20V3H6.5A2.5 2.5 0 0 0 4 5.5z"/>'],
        lupa: ['#c4b5fd', '<circle cx="11" cy="11" r="7"/><path d="M21 21l-4.3-4.3"/>'],
        cupom: ['#e879f9', '<path d="M3 9a3 3 0 0 0 0 6v3h18v-3a3 3 0 0 1 0-6V6H3z"/><path d="M14 6v12" stroke-dasharray="2 2"/>'],
        olho: ['#c4b5fd', '<path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7S2 12 2 12z"/><circle cx="12" cy="12" r="3"/>'],
        chat: ['#38bdf8', '<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>'],
        celular: ['#c4b5fd', '<rect x="7" y="2" width="10" height="20" rx="2"/><path d="M11 18h2"/>'],
        carrinho: ['#e879f9', '<circle cx="9" cy="20" r="1.4"/><circle cx="18" cy="20" r="1.4"/><path d="M2 3h3l2.6 12.4a2 2 0 0 0 2 1.6h8.6a2 2 0 0 0 2-1.5L22 8H6"/>'],
        foguete: ['#f472b6', '<path d="M5 15c-1.5 1.5-2 5-2 5s3.5-.5 5-2"/><path d="M9 15l-3-3c1-4 4.5-8 12-9-1 7.5-5 11-9 12z"/><circle cx="15" cy="9" r="1.5"/>'],
        estrela: ['#facc15', '<path d="M12 3l2.8 5.7 6.2.9-4.5 4.4 1 6.2L12 17.3 6.5 20.2l1-6.2L3 9.6l6.2-.9z"/>'],
        coracao: ['#f472b6', '<path d="M12 20s-8-5-8-11a4.5 4.5 0 0 1 8-2.8A4.5 4.5 0 0 1 20 9c0 6-8 11-8 11z"/>'],
        coroa: ['#facc15', '<path d="M3 8l4.5 4L12 5l4.5 7L21 8l-2 11H5z"/>'],
        festa: ['#e879f9', '<path d="M4 20l5-14 9 9z"/><path d="M14 4l1 2M19 5l-2 1M20 10h-2"/>'],
        relogio: ['#fbbf24', '<circle cx="12" cy="13" r="8"/><path d="M12 9v4l2.5 1.5M9 2h6"/>'],
        cadeado: ['#c4b5fd', '<rect x="5" y="11" width="14" height="10" rx="2"/><path d="M8 11V7a4 4 0 0 1 8 0v4"/>'],
        servidor: ['#a855f7', '<rect x="3" y="4" width="18" height="7" rx="2"/><rect x="3" y="13" width="18" height="7" rx="2"/><path d="M7 7.5h.01M7 16.5h.01"/>'],
        link: ['#38bdf8', '<path d="M10 13a5 5 0 0 0 7.5.5l3-3a5 5 0 0 0-7-7l-1.7 1.7"/><path d="M14 11a5 5 0 0 0-7.5-.5l-3 3a5 5 0 0 0 7 7l1.7-1.7"/>'],
        musica: ['#f472b6', '<path d="M9 18V5l12-2v13"/><circle cx="6" cy="18" r="3"/><circle cx="18" cy="16" r="3"/>'],
        jogo: ['#4ade80', '<rect x="2" y="7" width="20" height="11" rx="4"/><path d="M7 11v3M5.5 12.5h3M16 12h.01M18 14h.01"/>'],
        casa: ['#a78bfa', '<path d="M3 11l9-7 9 7v9a1 1 0 0 1-1 1h-5v-6h-6v6H4a1 1 0 0 1-1-1z"/>'],
        ferramenta: ['#c4b5fd', '<path d="M14.7 6.3a4 4 0 0 0-5.4 5.4L3 18l3 3 6.3-6.3a4 4 0 0 0 5.4-5.4l-2.5 2.5-2.4-.6-.6-2.4z"/>'],
        video: ['#f87171', '<rect x="2" y="6" width="14" height="12" rx="2"/><path d="M16 10l6-3v10l-6-3z"/>'],
        foto: ['#38bdf8', '<rect x="3" y="5" width="18" height="14" rx="2"/><circle cx="9" cy="10" r="2"/><path d="M21 16l-5-5-8 8"/>'],
        sino: ['#fbbf24', '<path d="M18 8a6 6 0 0 0-12 0c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.7 21a2 2 0 0 1-3.4 0"/>'],
        ponto: ['#e879f9', '<circle cx="12" cy="12" r="4" fill="currentColor"/>']
    };
    var MAPA = {
        '📦': 'caixa', '🗃': 'caixa', '✈': 'aviao', '🛫': 'aviao', '🌐': 'globo', '🌍': 'globo', '🌎': 'globo', '🌏': 'globo', '🤖': 'robo', '👾': 'robo',
        '📢': 'mega', '📣': 'mega', '🔊': 'mega', '🔥': 'fogo', '⚡': 'raio', '✅': 'ok', '✔': 'ok', '☑': 'ok', '🟢': 'ok', '❌': 'x', '✖': 'x', '⛔': 'x', '🚫': 'x', '🔴': 'x',
        '⚠': 'alerta', '❗': 'alerta', '❕': 'alerta', '🪙': 'moeda', '💰': 'moeda', '💵': 'moeda', '💲': 'moeda', '💎': 'moeda', '🎁': 'presente', '📚': 'livro', '📖': 'livro', '📘': 'livro',
        '🔎': 'lupa', '🔍': 'lupa', '🎫': 'cupom', '🎟': 'cupom', '👀': 'olho', '👁': 'olho', '💬': 'chat', '🗨': 'chat', '📱': 'celular', '📲': 'celular', '🛒': 'carrinho', '🛍': 'carrinho',
        '🚀': 'foguete', '⭐': 'estrela', '🌟': 'estrela', '✨': 'estrela', '❤': 'coracao', '💜': 'coracao', '💖': 'coracao', '👑': 'coroa', '🎉': 'festa', '🥳': 'festa',
        '⏰': 'relogio', '⏳': 'relogio', '⌛': 'relogio', '🕐': 'relogio', '🔒': 'cadeado', '🔐': 'cadeado', '🖥': 'servidor', '💻': 'servidor', '🗄': 'servidor', '🔗': 'link',
        '🎵': 'musica', '🎶': 'musica', '🎮': 'jogo', '🕹': 'jogo', '🏠': 'casa', '🏡': 'casa', '🛠': 'ferramenta', '🔧': 'ferramenta', '⚙': 'ferramenta', '🎬': 'video', '📹': 'video', '▶': 'video',
        '📷': 'foto', '📸': 'foto', '🖼': 'foto', '🔔': 'sino', '🔹': 'ponto', '🔸': 'ponto', '🔷': 'ponto', '🔶': 'ponto', '▪': 'ponto', '•': null
    };
    var RE = /(?:[\u{1F000}-\u{1FAFF}\u{2600}-\u{27BF}\u{2B00}-\u{2BFF}\u{1F1E6}-\u{1F1FF}\u{231A}-\u{23FF}\u{25AA}-\u{25FE}]|\u{FE0F}|\u{200D}|\u{20E3})+/gu;
    var PULA = { SCRIPT: 1, STYLE: 1, TEXTAREA: 1, INPUT: 1, CODE: 1, PRE: 1, NOSCRIPT: 1, OPTION: 1, SELECT: 1, TITLE: 1 };
    function icone(seq) {
        var limpo = seq.replace(/[\u{FE0F}\u{200D}\u{20E3}\u{1F3FB}-\u{1F3FF}]/gu, '');
        var primeiro = Array.from(limpo)[0];
        var nome = primeiro && MAPA[primeiro];
        if (!nome || !I[nome]) return null;
        var sp = document.createElement('span');
        sp.className = 'dvemo';
        sp.style.color = I[nome][0];
        sp.innerHTML = '<svg ' + P + '>' + I[nome][1] + '</svg>';
        return sp;
    }
    function trocar(t) {
        var txt = t.nodeValue, frag = document.createDocumentFragment(), ult = 0, m;
        RE.lastIndex = 0;
        while ((m = RE.exec(txt))) {
            if (m.index > ult) frag.appendChild(document.createTextNode(txt.slice(ult, m.index)));
            var ic = icone(m[0]);
            if (ic) frag.appendChild(ic);
            ult = m.index + m[0].length;
            if (!ic && txt[ult] === ' ') ult++;
        }
        if (ult < txt.length) frag.appendChild(document.createTextNode(txt.slice(ult)));
        t.parentNode.replaceChild(frag, t);
    }
    function limpar(raiz) {
        if (!raiz) return;
        var w = document.createTreeWalker(raiz, NodeFilter.SHOW_TEXT, {
            acceptNode: function (n) {
                var p = n.parentNode;
                while (p && p !== raiz) { if (PULA[p.nodeName] || p.isContentEditable || (p.classList && p.classList.contains('dvemo'))) return NodeFilter.FILTER_REJECT; p = p.parentNode; }
                RE.lastIndex = 0;
                return RE.test(n.nodeValue) ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_REJECT;
            }
        });
        var lista = [], n;
        while ((n = w.nextNode())) lista.push(n);
        lista.forEach(trocar);
        document.querySelectorAll('option').forEach(function (o) { RE.lastIndex = 0; if (RE.test(o.text)) { RE.lastIndex = 0; o.text = o.text.replace(RE, '').trim(); } });
    }
    var css = document.createElement('style');
    css.textContent = '.dvemo{display:inline-flex;vertical-align:-.15em;margin:0 .28em 0 0;filter:drop-shadow(0 0 4px currentColor)}.dvemo svg{width:1.05em;height:1.05em}';
    document.head.appendChild(css);
    function tudo() { limpar(document.body); }
    if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', tudo); else tudo();
    var fila = null;
    new MutationObserver(function () { if (fila) return; fila = setTimeout(function () { fila = null; tudo(); }, 120); })
        .observe(document.documentElement, { childList: true, subtree: true });
})();
FIMDVCL
mkdir -p "$(dirname "$L/public/dvcl-natal.css")"
cat > "$L/public/dvcl-natal.css" <<'FIMDVCL'
/* DVCLhost — Modo Natal (ligado pelo dono no Painel) */
.dvnatal-luzes { position: fixed; left: 0; right: 0; top: 57px; z-index: 1030; height: 34px; pointer-events: none; overflow: hidden; }
.dvnatal-luzes svg { position: absolute; left: 0; top: 0; width: 100%; height: 34px; }
.dvnatal-luzes .fio { fill: none; stroke: #14532d; stroke-width: 3; }
.dvnatal-luzes .lz { animation: dvnPisca 1.4s ease-in-out infinite; }
.dvnatal-luzes .lz:nth-child(3n) { animation-delay: .45s; } .dvnatal-luzes .lz:nth-child(3n+1) { animation-delay: .9s; }
@keyframes dvnPisca { 50% { opacity: .25; } }
.dvnatal-neve { position: fixed; inset: 0; z-index: 1029; pointer-events: none; }
.dvnatal .dvb-av { position: relative; }
.dvnatal .dvb-av::after { content: ""; position: absolute; top: -14px; right: -6px; width: 36px; height: 30px; transform: rotate(18deg);
    background: no-repeat center/contain url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 34'%3E%3Cpath d='M4 26 C10 6 26 0 34 8 L30 12 C26 8 18 10 16 26Z' fill='%23dc2626'/%3E%3Crect x='2' y='24' width='22' height='7' rx='3.5' fill='%23fff'/%3E%3Ccircle cx='34' cy='9' r='4' fill='%23fff'/%3E%3C/svg%3E"); }
.dvnatal .dvb-coroa { color: #16a34a !important; }
.dvnatal .dvx-criar { background: linear-gradient(90deg, rgba(185, 28, 28, .85), rgba(124, 58, 237, .85), rgba(21, 128, 61, .85)) !important; }
.dvnatal-selo { display: inline-flex; align-items: center; gap: 5px; margin-left: 6px; padding: 1px 8px; border-radius: 999px; font-size: 10px; font-weight: 900;
    color: #fff; background: linear-gradient(90deg, #dc2626, #16a34a); vertical-align: middle; }
@media (prefers-reduced-motion: reduce) { .dvnatal-neve { display: none; } .dvnatal-luzes .lz { animation: none; } }
FIMDVCL
mkdir -p "$(dirname "$L/public/dvcl-natal.js")"
cat > "$L/public/dvcl-natal.js" <<'FIMDVCL'
/* DVCLhost — Modo Natal: luzinhas, neve leve e "Feliz Natal" */
(function () {
    document.documentElement.classList.add('dvnatal');
    document.body && document.body.classList.add('dvnatal');
    // luzinhas embaixo do topo
    var cores = ['#ef4444', '#facc15', '#22c55e', '#38bdf8', '#e879f9'];
    var luz = document.createElement('div'); luz.className = 'dvnatal-luzes';
    var w = 1600, n = 32, svg = '<svg viewBox="0 0 ' + w + ' 34" preserveAspectRatio="none"><path class="fio" d="';
    for (var i = 0; i <= n; i++) { var x = i * w / n; svg += (i ? ' Q ' + (x - w / n / 2) + ' 22 ' : 'M ') + x + ' 4'; }
    svg += '"/>';
    for (var j = 0; j < n; j++) { var cx = j * w / n + w / n / 2; svg += '<ellipse class="lz" cx="' + cx + '" cy="20" rx="6" ry="9" fill="' + cores[j % cores.length] + '" style="filter:drop-shadow(0 0 6px ' + cores[j % cores.length] + ')"/>'; }
    luz.innerHTML = svg + '</svg>';
    document.body.appendChild(luz);
    // neve leve
    var c = document.createElement('canvas'); c.className = 'dvnatal-neve'; document.body.appendChild(c);
    var g = c.getContext('2d'), F = [], W, H;
    function tam() { W = c.width = innerWidth; H = c.height = innerHeight; }
    tam(); addEventListener('resize', tam);
    for (var k = 0; k < 45; k++) F.push({ x: Math.random() * W, y: Math.random() * H, r: 1 + Math.random() * 2.4, v: .3 + Math.random() * .8, d: Math.random() * 6 });
    (function anda() {
        g.clearRect(0, 0, W, H); g.fillStyle = 'rgba(255,255,255,.85)';
        F.forEach(function (f) { f.y += f.v; f.d += .01; f.x += Math.sin(f.d) * .4; if (f.y > H) { f.y = -5; f.x = Math.random() * W; } g.beginPath(); g.arc(f.x, f.y, f.r, 0, 6.3); g.fill(); });
        requestAnimationFrame(anda);
    })();
    // saudação de Natal no Painel
    function oi() { var el = document.getElementById('dvbOi'); if (el) el.textContent = 'Feliz Natal,'; }
    oi(); setTimeout(oi, 50);
})();
FIMDVCL
cat > /tmp/dvcl-ajustes.sh <<'FIMDVCL'
# DVCLhost - ajustes nos layouts da loja e no painel (rodapé organizado + sem zoom). Uso: bash ajustes-layout.sh /var/www/ctrlpanel /var/www/pterodactyl
L="$1"; P="$2"
for f in "$L"/themes/DVCL/views/layouts/*.blade.php; do
  [ -f "$f" ] || continue
  grep -q "user-scalable=no" "$f" || sed -i 's#content="width=device-width, initial-scale=1"#content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no"#' "$f"
done
M="$L/themes/DVCL/views/layouts/main.blade.php"
[ -f "$M" ] && python3 - "$M" <<'PYDVCL'
import re, sys
p = sys.argv[1]; s = open(p, encoding='utf-8').read()
novo = ('<span class="dvcl-rodape"><span class="m">DVCL<span>host</span> &copy; {{ date(\'Y\') }}</span>'
        '<small>Hospedagem de bots 24h &bull; Todos os direitos reservados</small>'
        '<small>by DOCTOR VALEYARD &bull; Powered by <a href="https://CtrlPanel.gg">CtrlPanel</a></small></span>')
s2 = re.sub(r"Copyright &copy; \{\{ date\('Y'\) \}\}.*?\{\{ date\('Y'\) \}\}\.", lambda m: novo, s, flags=re.S)
if s2 != s: open(p, 'w', encoding='utf-8').write(s2)
PYDVCL
# tabelas em português e em caixinhas no celular
if [ -f "$M" ]; then
  sed -i '/dvcl-tabelas\.js/d' "$M"
  TAG="<script src=\"/dvcl-tabelas.js?v={{ @filemtime(public_path('dvcl-tabelas.js')) }}\"></script>"
  if grep -q "dataTables.bootstrap4.min.js" "$M"; then
    sed -i "\#dataTables.bootstrap4.min.js#a $TAG" "$M"
  else
    sed -i "s#</body>#$TAG\n</body>#" "$M"
  fi
fi
# saldo lá em cima com a cara das DVCLcoins (moeda + nome + botão +)
[ -f "$M" ] && python3 - "$M" <<'PYDVCL'
import sys
p = sys.argv[1]; s = open(p, encoding='utf-8').read()
velho = '<small><i class="mr-2 fas fa-coins"></i></small>{{ Currency::formatForDisplay(Auth::user()->credits) }}'
novo = ('<span class="dvsal"><span class="dvsal-ic"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">'
        '<ellipse cx="12" cy="6.5" rx="7" ry="3"/><path d="M5 6.5v5c0 1.7 3.1 3 7 3s7-1.3 7-3v-5"/><path d="M5 11.5v5c0 1.7 3.1 3 7 3s7-1.3 7-3v-5"/></svg></span>'
        '<span class="dvsal-v"><b>{{ Currency::formatForDisplay(Auth::user()->credits, 0) }}</b><small>DVCLcoins</small></span>'
        '<span class="dvsal-mais"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round"><path d="M12 5v14M5 12h14"/></svg></span></span>')
if 'class="dvsal"' not in s and velho in s:
    s = s.replace(velho, novo, 1); open(p, 'w', encoding='utf-8').write(s)
PYDVCL
# Modo Natal: o dono liga e desliga no Painel (arquivo storage/app/dvcl-natal)
cat > "$L/routes/dvcl-natal.php" <<'NATALDVCL'
<?php
// DVCLhost — liga/desliga o Modo Natal (só o dono)
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Route;

Route::middleware(['auth'])->post('/admin/dvcl-natal', function () {
    $u = Auth::user();
    $dono = (int) \App\Models\User::query()->orderBy('id')->value('id');
    abort_unless($u && ($u->hasRole('Admin') || (int) $u->id === $dono), 403);
    $f = storage_path('app/dvcl-natal');
    if (file_exists($f)) { @unlink($f); $ligado = false; } else { @file_put_contents($f, date('c')); $ligado = true; }
    return back()->with('success', $ligado ? 'Modo Natal ligado! Todo mundo já vê as luzinhas e a neve.' : 'Modo Natal desligado. Voltou ao normal.');
})->name('admin.dvclnatal');
NATALDVCL
grep -q "dvcl-natal.php" "$L/routes/web.php" || printf "\nrequire __DIR__ . '/dvcl-natal.php';\n" >> "$L/routes/web.php"
if [ -f "$M" ] && ! grep -q "dvcl-natal.js" "$M"; then
  sed -i "s#</body>#@if (file_exists(storage_path('app/dvcl-natal')))<link rel=\"stylesheet\" href=\"/dvcl-natal.css?v={{ @filemtime(public_path('dvcl-natal.css')) }}\"><script src=\"/dvcl-natal.js?v={{ @filemtime(public_path('dvcl-natal.js')) }}\"></script>@endif\n</body>#" "$M"
fi
(cd "$L" && php artisan route:clear >/dev/null 2>&1)
# avisos em português
[ -f "$M" ] && sed -i "s#title: 'Oops...',#title: 'Não deu certo',#" "$M"
# editar usuário com espaço no nome não quebra mais o painel (o painel só aceita nome sem espaço)
U="$L/app/Http/Controllers/Admin/UserController.php"
if [ -f "$U" ] && grep -q '"username" => $user->name,' "$U"; then
  sed -i 's#"username" => $user->name,#"username" => (\\Illuminate\\Support\\Str::slug($user->name, ".") ?: "usuario"),#' "$U"
  sed -i "s#->with('success', 'User updated!')#->with('success', 'Usuário atualizado!')#" "$U"
  sed -i "s#__('User updated, but failed to update on pterodactyl: ' . \$e->getMessage())#'Salvo na loja, mas o painel dos servidores não aceitou a mudança. Tente de novo ou fale com o suporte.'#" "$U"
fi
W="$P/resources/views/templates/wrapper.blade.php"
if [ -f "$W" ] && ! grep -q "user-scalable=no" "$W"; then
  sed -i 's#initial-scale=1"#initial-scale=1, maximum-scale=1, user-scalable=no"#' "$W"
fi
FIMDVCL
bash /tmp/dvcl-ajustes.sh "$L" "$P"; rm -f /tmp/dvcl-ajustes.sh
V=$(date +%s)
W="$P/resources/views/templates/wrapper.blade.php"
if grep -q "dvcl-painel.css" "$W"; then sed -i "s|dvcl-painel.css?v=[0-9]*|dvcl-painel.css?v=$V|" "$W"; else sed -i "s|</head>|    <link rel=\"stylesheet\" href=\"/dvcl-painel.css?v=$V\">\n    </head>|" "$W"; fi
for f in "$L"/themes/DVCL/views/layouts/*.blade.php; do sed -i "s|dvcl-tema.css') }}?v=[0-9]*|dvcl-tema.css') }}?v=$V|" "$f"; done
sed -i "s|/dvcl-site.css?v=[0-9]*|/dvcl-site.css?v=$V|" "$L/public/inicio/index.html" "$L/public/ajuda/index.html"
chown -R www-data:www-data "$P/public" "$W" "$L/public" "$L/themes"
(cd "$P" && php artisan view:clear >/dev/null 2>&1); (cd "$L" && php artisan view:clear >/dev/null 2>&1)
echo -e "\033[1;32m[✔]\033[0m Visual atualizado: fundo animado, página inicial, loja, servidores, menu e painel! Feche e abra as páginas de novo."
