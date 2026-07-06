#!/usr/bin/env bash
set -euo pipefail
docker ps --filter "name=gitlab-local" --filter "name=gitlab-runner-local"
if curl -I http://localhost:8088 >/dev/null 2>&1; then
  echo "[OK] GitLab respondeu em http://localhost:8088"
else
  echo "[INFO] GitLab local não respondeu. Em prova de 1 hora, responda conceitualmente."
fi
