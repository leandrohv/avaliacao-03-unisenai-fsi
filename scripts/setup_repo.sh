#!/usr/bin/env bash
set -euo pipefail

echo "Preparando repositório local para avaliação SAST..."

mkdir -p logs reports evidencias scripts
touch logs/.gitkeep reports/.gitkeep evidencias/.gitkeep

required_files=(
  "app/main.py"
  "app/security_examples.py"
  "requirements.txt"
  "Dockerfile"
  "docker-compose.yml"
  ".gitlab-ci.yml"
  "README.md"
  "RESOLUCAO_DA_PROVA.md"
)

for file in "${required_files[@]}"; do
  if [ -f "$file" ]; then
    echo "[OK] $file"
  else
    echo "[PENDENTE] Arquivo obrigatório ausente: $file"
  fi
done

echo "Preparação concluída."
