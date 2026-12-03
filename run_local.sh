#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
launch_port="${PORT:-}"
if [[ -f .env ]]; then
    set -a
    source ./.env
    set +a
fi
export PYTHONDONTWRITEBYTECODE=1
python -m scripts.prepare_local
python -m server.seed_demo
exec python -m uvicorn server.app:app --host 127.0.0.1 --port "${launch_port:-${PORT:-8768}}"
