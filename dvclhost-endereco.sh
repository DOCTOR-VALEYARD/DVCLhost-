#!/usr/bin/env bash
# DVCLhost - troca o endereço da loja e do painel (ex: pra dvclhost.duckdns.org)
G='\033[1;32m'; R='\033[1;31m'; Y='\033[1;33m'; C='\033[1;36m'; M='\033[1;35m'; N='\033[0m'
ok()    { echo -e "${G}[✔]${N} $*"; }
info()  { echo -e "${C}[•]${N} $*"; }
erro()  { echo -e "${R}[✘]${N} $*"; }
PAINEL=/var/www/pterodactyl
LOJA=/var/www/ctrlpanel
DADOS=/root/dvclhost-dados.txt
NG=/etc/nginx/sites-available
WINGS=/etc/pterodactyl/config.yml

[[ $EUID -eq 0 ]] || { erro "Rode como root."; exit 1; }
[[ -f "$NG/dvclhost-loja.conf" && -f "$NG/dvclhost-painel.conf" && -f "$PAINEL/.env" && -f "$LOJA/.env" ]] \
  || { erro "Não achei a DVCLhost instalada nesta VPS."; exit 1; }
command -v dig >/dev/null || apt-get install -y dnsutils >/dev/null 2>&1

VELHO_LOJA=$(awk '/server_name/{gsub(";","",$2); print $2; exit}' "$NG/dvclhost-loja.conf")
VELHO_PAINEL=$(awk '/server_name/{gsub(";","",$2); print $2; exit}' "$NG/dvclhost-painel.conf")
IP=$(curl -4 -fsS --max-time 10 https://api.ipify.org || hostname -I | awk '{print $1}')

echo -e "\n${M}===== DVCLhost • Trocar endereço =====${N}"
echo -e "  Endereço atual: ${C}${VELHO_LOJA}${N}"
echo -e "  IP da VPS:      ${C}${IP}${N}  (o DuckDNS tem que estar com esse IP)\n"
read -rp "$(echo -e "${M}?${N} Endereço novo [dvclhost.duckdns.org]: ")" NOVO </dev/tty
NOVO=${NOVO:-dvclhost.duckdns.org}
NOVO=${NOVO#http://}; NOVO=${NOVO#https://}; NOVO=${NOVO%%/*}; NOVO=$(echo "$NOVO" | tr 'A-Z' 'a-z')
NOVO_LOJA="$NOVO"; NOVO_PAINEL="painel.$NOVO"
[[ "$NOVO_LOJA" == "$VELHO_LOJA" ]] && { ok "Esse já é o endereço atual."; exit 0; }

# 1) o endereço novo tem que apontar pra esta VPS
for h in "$NOVO_LOJA" "$NOVO_PAINEL"; do
  r=$(dig +short A "$h" @1.1.1.1 | tail -n1)
  if [[ "$r" != "$IP" ]]; then
    erro "$h aponta pra '${r:-nada}', não pra $IP."
    echo "   No DuckDNS, coloque o IP $IP e clique em update ip. Espere 2 minutos e rode de novo."
    exit 1
  fi
done
ok "Endereço novo aponta pra esta VPS."

# 2) nginx + HTTPS (se falhar, volta tudo como estava)
EMAIL=$(cd "$LOJA" && php -r 'require "vendor/autoload.php"; $a=require "bootstrap/app.php"; $a->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap(); echo optional(App\Models\User::orderBy("id")->first())->email;' 2>/dev/null)
[[ "$EMAIL" == *@* ]] || EMAIL="admin@dvclhost.com"
BKP=/root/dvclhost-nginx-antes-$(date +%s)
mkdir -p "$BKP" && cp "$NG/dvclhost-loja.conf" "$NG/dvclhost-painel.conf" "$BKP/"

site_nginx() { # $1=nome $2=host $3=pasta $4=página da raiz (opcional)
RAIZ=""
[ -n "${4:-}" ] && RAIZ="    location = / {
        try_files $4 /index.php?\$query_string;
    }
"
cat > "$NG/$1.conf" <<NGINX
server {
    listen 80;
    server_name $2;
    root $3/public;
    index index.php index.html;
    access_log /var/log/nginx/$1-access.log;
    error_log  /var/log/nginx/$1-error.log error;
    client_max_body_size 100m;
    client_body_timeout 120s;
    sendfile off;

${RAIZ}    location / {
        try_files \$uri \$uri/ /index.php?\$query_string;
    }
    location ~ \.php\$ {
        fastcgi_split_path_info ^(.+\.php)(/.+)\$;
        fastcgi_pass unix:/run/php/php8.3-fpm.sock;
        fastcgi_index index.php;
        include fastcgi_params;
        fastcgi_param PHP_VALUE "upload_max_filesize = 100M \n post_max_size=100M";
        fastcgi_param SCRIPT_FILENAME \$document_root\$fastcgi_script_name;
        fastcgi_param HTTP_PROXY "";
        fastcgi_intercept_errors off;
        fastcgi_buffer_size 16k;
        fastcgi_buffers 4 16k;
        fastcgi_connect_timeout 300;
        fastcgi_send_timeout 300;
        fastcgi_read_timeout 300;
    }
    location ~ /\.ht {
        deny all;
    }
}
NGINX
}
voltar() {
  cp "$BKP/dvclhost-loja.conf" "$BKP/dvclhost-painel.conf" "$NG/"
  systemctl restart nginx
  erro "$1"; echo "   Voltei tudo pro endereço antigo ($VELHO_LOJA). Nada quebrou."; exit 1
}

info "Gerando o HTTPS do endereço novo..."
site_nginx dvclhost-painel "$NOVO_PAINEL" "$PAINEL"
site_nginx dvclhost-loja "$NOVO_LOJA" "$LOJA" /inicio/index.html
nginx -t >/dev/null 2>&1 && systemctl restart nginx || voltar "Erro no Nginx."
for h in "$NOVO_PAINEL" "$NOVO_LOJA"; do
  certbot --nginx -d "$h" --non-interactive --agree-tos -m "$EMAIL" --redirect >/dev/null 2>&1 \
    || voltar "Não deu pra gerar o HTTPS de $h (tente de novo daqui a uns minutos)."
done
ok "HTTPS ligado em $NOVO_LOJA e $NOVO_PAINEL."

# 3) painel dos bots + node + wings
setenv() { local arq="$1" k="$2" v="$3"; if grep -q "^${k}=" "$arq"; then sed -i "s|^${k}=.*|${k}=${v}|" "$arq"; else echo "${k}=${v}" >> "$arq"; fi; }
setenv "$PAINEL/.env" APP_URL "https://$NOVO_PAINEL"
mysql -u root panel -e "UPDATE nodes SET fqdn='${NOVO_PAINEL}' WHERE fqdn='${VELHO_PAINEL}';"
cp "$WINGS" "$WINGS.antes" && sed -i "s|${VELHO_PAINEL}|${NOVO_PAINEL}|g" "$WINGS"
(cd "$PAINEL" && php artisan config:cache >/dev/null 2>&1; chown -R www-data:www-data "$PAINEL")
systemctl restart wings pteroq
ok "Painel dos bots atualizado."

# 4) loja
setenv "$LOJA/.env" APP_URL "https://$NOVO_LOJA"
(cd "$LOJA" && DV_URL="https://$NOVO_PAINEL" php -r 'require "vendor/autoload.php"; $a=require "bootstrap/app.php"; $a->make(Illuminate\Contracts\Console\Kernel::class)->bootstrap(); $p=app(App\Settings\PterodactylSettings::class); $p->panel_url=getenv("DV_URL"); $p->save(); echo "OK\n";' >/dev/null)
(cd "$LOJA" && php artisan optimize:clear >/dev/null 2>&1; chown -R www-data:www-data "$LOJA")
systemctl restart php8.3-fpm nginx ctrlpanel
ok "Loja atualizada."

# 5) apaga o certificado velho e atualiza as anotações
certbot delete --cert-name "$VELHO_LOJA" --non-interactive >/dev/null 2>&1 || true
certbot delete --cert-name "$VELHO_PAINEL" --non-interactive >/dev/null 2>&1 || true
[[ -f "$DADOS" ]] && sed -i -e "s|${VELHO_PAINEL}|${NOVO_PAINEL}|g" -e "s|${VELHO_LOJA}|${NOVO_LOJA}|g" "$DADOS"

echo
echo -e "${G}=====================================================${N}"
echo -e "${G}   ENDEREÇO NOVO NO AR! 🚀${N}"
echo -e "${G}=====================================================${N}"
echo -e "  Loja (clientes):  ${C}https://${NOVO_LOJA}${N}"
echo -e "  Painel dos bots:  ${C}https://${NOVO_PAINEL}${N}"
echo
echo -e "  Troque o Webhook no Mercado Pago por:"
echo -e "  ${Y}https://${NOVO_LOJA}/payment/MercadoPagoWebhook${N}"
echo
