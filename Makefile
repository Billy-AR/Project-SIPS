.PHONY: up down build logs seed db-only dev-mysql restart ps

up:
	docker compose up -d --build

down:
	docker compose down

build:
	docker compose build

logs:
	docker compose logs -f --tail=100

ps:
	docker compose ps

# Hanya MySQL untuk dev lokal (API/Web di host via bun)
db-only:
	docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d mysql

seed:
	docker compose exec api bun run prisma/seed.ts

# Structure helper
tree:
	@echo "apps/ api web ocr | packages/ shared | docker/ storage/"

restart:
	docker compose restart

# Backup MySQL
backup:
	@mkdir -p backups
	docker compose exec -T mysql mysqldump -u root -p"$$MYSQL_ROOT_PASSWORD" --single-transaction --routines $$MYSQL_DATABASE > backups/arsip_$$(date +%Y%m%d_%H%M%S).sql
	@echo "Backup saved to backups/"
