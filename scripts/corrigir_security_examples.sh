#!/usr/bin/env bash
set -euo pipefail

TARGET_FILE="app/security_examples.py"
BACKUP_FILE="app/security_examples.py.bak"

echo "[INFO] Iniciando correção automática do arquivo ${TARGET_FILE}..."

if [ ! -f "$TARGET_FILE" ]; then
  echo "[ERRO] Arquivo ${TARGET_FILE} não encontrado."
  echo "[ERRO] Execute este script a partir da raiz do projeto task-manager-sast."
  exit 1
fi

echo "[INFO] Criando backup em ${BACKUP_FILE}..."
cp "$TARGET_FILE" "$BACKUP_FILE"

cat > "$TARGET_FILE" <<'PYTHON'
import os
import subprocess

# Este arquivo contém exemplos ajustados após análise SAST com Bandit.
# Correções aplicadas:
# - Remoção de segredo hardcoded direto no código.
# - Remoção de subprocess com shell=True.
# - Substituição de assert por verificação explícita.

SECRET_KEY = os.environ.get("APP_SECRET_KEY")

if not SECRET_KEY:
    raise RuntimeError("APP_SECRET_KEY não configurada no ambiente.")


def run_system_command(command_name):
    allowed_commands = {
        "list": ["ls", "-la"],
        "date": ["date"]
    }

    if command_name not in allowed_commands:
        raise ValueError("Comando não permitido.")

    result = subprocess.run(
        allowed_commands[command_name],
        check=True,
        capture_output=True,
        text=True
    )

    return result.stdout


def check_admin(user):
    if user != "admin":
        raise PermissionError("Usuário não autorizado.")

    return True
PYTHON

echo "[OK] Arquivo ${TARGET_FILE} corrigido com sucesso."
echo "[OK] Backup mantido em ${BACKUP_FILE}."

echo "[INFO] Conteúdo atual do arquivo corrigido:"
echo "----------------------------------------"
cat "$TARGET_FILE"
echo "----------------------------------------"

echo "[INFO] Para validar novamente com Bandit, execute:"
echo "docker compose up -d --build"
echo "docker compose exec task-manager bandit -r app/ -f json -o evidencias/bandit-report-pos-correcao.json || true"