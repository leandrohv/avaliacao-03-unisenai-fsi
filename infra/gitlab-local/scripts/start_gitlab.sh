#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
if [ ! -f .env ]; then
  cp .env.example .env
fi
docker compose --env-file .env -f docker-compose.gitlab.yml up -d
echo "GitLab local solicitado. Acesse http://localhost:8088 após a inicialização."
