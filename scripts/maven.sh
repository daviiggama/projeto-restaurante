#!/usr/bin/env bash
# Equivalente macOS/Linux de maven.ps1.
# 1. Recebe os argumentos; se nenhum, usa clean verify.
if [ "$#" -eq 0 ]; then set -- clean verify; fi
# 2. Localiza a raiz do laboratório (pasta acima de scripts).
RAIZ="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$RAIZ" || exit 1
# 3. Executa o Maven com cache local em .m2/repository dentro do laboratório.
exec mvn "-Dmaven.repo.local=$RAIZ/.m2/repository" "$@"
