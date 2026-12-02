#!/usr/bin/env bash
# Inicia o Tomcat 10.1 (Homebrew) na porta 8080 com CATALINA_BASE em .local/tomcat-soap.
# A senha do banco vem de .local/senha-restaurante.txt (ignorado pelo Git); as senhas ADMIN/GARCOM
# podem ser informadas por RESTAURANTE_ADMIN_PASSWORD/RESTAURANTE_GARCOM_PASSWORD (ou são geradas em .local).
RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
export CATALINA_HOME="$(brew --prefix tomcat@10)/libexec"
export CATALINA_BASE="$RAIZ/.local/tomcat-soap"
export DB_URL="jdbc:mysql://localhost:3306/restaurante_soap?connectionTimeZone=UTC"
export DB_USER="restaurante"
export DB_PASSWORD="$(tr -d '\n' < "$RAIZ/.local/senha-restaurante.txt")"
if [ -z "$RESTAURANTE_ADMIN_PASSWORD" ]; then
  [ -f "$RAIZ/.local/senha-admin.txt" ] || openssl rand -hex 12 > "$RAIZ/.local/senha-admin.txt"
  export RESTAURANTE_ADMIN_PASSWORD="$(tr -d '\n' < "$RAIZ/.local/senha-admin.txt")"
fi
if [ -z "$RESTAURANTE_GARCOM_PASSWORD" ]; then
  [ -f "$RAIZ/.local/senha-garcom.txt" ] || openssl rand -hex 12 > "$RAIZ/.local/senha-garcom.txt"
  export RESTAURANTE_GARCOM_PASSWORD="$(tr -d '\n' < "$RAIZ/.local/senha-garcom.txt")"
fi
export PUBLIC_BASE_URL="http://localhost:8080/restaurante"
exec "$CATALINA_HOME/bin/catalina.sh" "${@:-run}"
