#!/usr/bin/env bash

set -euo pipefail

cd "$(dirname "$0")"

if [ ! -x .venv/bin/python ]; then
    echo "Ambiente virtual nao encontrado."
    echo "Crie o ambiente e instale as dependencias."
    echo "Consulte o README.md."
    exit 1
fi

exec .venv/bin/python -m streamlit run \
    scripts/gerar_app_completo_v2.py \
    --server.address=127.0.0.1 \
    --server.port=8513 \
    --browser.gatherUsageStats=false
