#!/usr/bin/env bash
set -euo pipefail

echo "Validação básica da avaliação..."

check_file() {
  if [ -f "$1" ]; then
    echo "[OK] Arquivo encontrado: $1"
  else
    echo "[PENDENTE] Arquivo não encontrado: $1"
  fi
}

check_content() {
  local file="$1"
  local pattern="$2"
  local label="$3"

  if [ -f "$file" ] && grep -qi "$pattern" "$file"; then
    echo "[OK] $label"
  else
    echo "[PENDENTE] $label"
  fi
}

check_file Dockerfile
check_file docker-compose.yml
check_file .gitlab-ci.yml
check_file requirements.txt
check_file README.md
check_file RESOLUCAO_DA_PROVA.md
check_file evidencias/bandit-report.json
check_file evidencias/estrutura-projeto.txt
check_file evidencias/docker-ps.txt
check_file evidencias/health.txt
check_file evidencias/gitlab-ci.txt
check_file evidencias/situacao-gitlab.txt
check_file evidencias/bandit-report-pos-correcao.json

check_content requirements.txt "bandit" "requirements.txt contém Bandit"
check_content .gitlab-ci.yml "security" ".gitlab-ci.yml contém stage security"
check_content .gitlab-ci.yml "bandit" ".gitlab-ci.yml contém job ou comando Bandit"

echo "Validação concluída."
