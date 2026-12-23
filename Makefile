.PHONY: setup dev test ci

setup:
	docker compose run --rm app make setup

dev:
	docker compose up

test:
	docker compose -f docker-compose.yml up --abort-on-container-exit --exit-code-from app

ci:
	@docker compose -p blog-test -f docker-compose.yml up --abort-on-container-exit --exit-code-from app; \
	code=$$?; \
	docker compose -p blog-test -f docker-compose.yml down -v; \
	exit $$code
