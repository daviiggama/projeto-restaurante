#!/usr/bin/env bash
# Equivalente macOS/Linux de configurar-sessao.ps1. Uso: source scripts/configurar-sessao.sh [soap|rest]
PROTOCOLO="${1:-soap}"
export DB_URL="jdbc:mysql://localhost:3306/restaurante_${PROTOCOLO}?connectionTimeZone=UTC"
export DB_USER='restaurante'
read -r -s -p 'Senha do banco: ' DB_PASSWORD; echo; export DB_PASSWORD
read -r -s -p 'Senha ADMIN (mínimo 12 caracteres): ' RESTAURANTE_ADMIN_PASSWORD; echo; export RESTAURANTE_ADMIN_PASSWORD
read -r -s -p 'Senha GARCOM (distinta, mínimo 12 caracteres): ' RESTAURANTE_GARCOM_PASSWORD; echo; export RESTAURANTE_GARCOM_PASSWORD
if [ "$PROTOCOLO" = soap ]; then export PUBLIC_BASE_URL='http://localhost:8080/restaurante'; else export PUBLIC_BASE_URL='http://localhost:8081'; fi
echo 'Variáveis configuradas somente neste terminal. Para celular, ajuste PUBLIC_BASE_URL para o IP acessível.'
