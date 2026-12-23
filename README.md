![CI](https://github.com/Senya0101/Docker-Compose/actions/workflows/push.yml/badge.svg)

JS Fastify Blog, упакованный в Docker Compose.

## Требования

- Docker Desktop с Docker Compose v2 (`docker compose version`)
- GNU Make (или запуск команд `docker compose` напрямую)

## Запуск

```bash
cp .env.example .env
make setup
make dev
# make setup
docker compose run --rm app make setup

# make dev
docker compose up