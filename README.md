![CI](https://github.com/Senya0101/Docker-Compose/actions/workflows/push.yml/badge.svg)

Учебный проект: блог на JS Fastify, упакованный в Docker Compose с Caddy и PostgreSQL.

## Требования

- Docker Desktop с Docker Compose **v2** (проверка: `docker compose version`)
- GNU Make — опционально для локального запуска на Windows; в GitHub Actions используется автоматически
- Git

## Запуск из нового клона

```bash
git clone https://github.com/Senya0101/Docker-Compose.git
cd Docker-Compose

cp .env.example .env

# Установка зависимостей приложения (один раз)
make setup
# или без make:
# docker compose run --rm app make setup

# Запуск приложения
make dev
# или без make:
# docker compose up

# make setup
docker compose run --rm app make setup

# make dev
docker compose up