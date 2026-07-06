# Task Manager SAST

Projeto pronto para avaliação prática de Fundamentos de Segurança da Informação.

## Foco

Segurança SAST aplicada em uma esteira DevSecOps com Docker, Docker Compose, GitLab CI/CD e Bandit.

## Execução rápida

```bash
chmod +x scripts/*.sh
./scripts/setup_repo.sh
docker compose up -d --build
curl http://localhost:8080/health
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
bandit -r app/ -f json -o evidencias/bandit-report.json
./scripts/validar_prova.sh
```

## Entrega

Preencha `RESOLUCAO_DA_PROVA.md`, gere as evidências solicitadas e compacte o projeto em `.zip` para envio no AVA.
