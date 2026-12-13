#!/usr/bin/env bash
# Conveniencia: build + up. Os comandos completos estao no README.md.
set -euo pipefail
cd "$(dirname "$0")"
docker compose build
docker compose up -d
echo
echo "Jogo:  http://localhost:${WEB_PORT:-8000}"
echo "Logs:  docker compose logs -f"
echo "Parar: docker compose down"
