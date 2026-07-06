# GitLab local em container

A execução real do GitLab local não é obrigatória em prova de 1 hora.

Este diretório existe para apoiar a compreensão da relação entre GitLab, GitLab Runner e `.gitlab-ci.yml`.

## Comandos opcionais

```bash
cp .env.example .env
chmod +x scripts/*.sh
./scripts/start_gitlab.sh
./scripts/check_gitlab.sh
```
