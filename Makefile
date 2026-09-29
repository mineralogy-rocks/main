BACKUP := 'db__$(shell date +%d.%m.%Y__%H-%M).dump'
#clear-backups:
#	# usage: make clear-backups
#	# the command clears all backups
#	@echo "\033[1m Clearing the backups...\033[0m"
#	@bash ./bin/clear-backups;

dump-prod-db:
	# usage: make dump-prod-db
	# the command dumps the production db to the ./_data/db/backup/ folder and fixes the permissions
	@echo "\033[1m1. Dumping production db...\033[0m"
	@bash ./bin/dump-prod-db ${BACKUP};

backups:
	docker-compose -f docker-compose.yaml run --rm database backups

restore-db:
	# usage: make restore-db backup=./_data/db/backup/db__*.sql.gz or make restore-db
	# the command restores the db from the specified backup or from the latest backup
	@echo "\033[1mRestoring local db...\033[0m"
	@bash ./bin/restore-db $(backup);

sync-prod-target:
	# usage: make sync-prod-target [target=local|dev] [flags="--skip-media --dry-run --yes"]
	# target defaults to "local" when omitted
	# dumps the production db + media and restores/mirrors them into the target environment
	@bash ./bin/sync-prod-target $(target) $(flags);

sync-agents:
	# usage: make sync-agents
	# the command creates symlinks from main/GENERAL.AGENTS.md to CLAUDE.md and AGENTS.md in the project root
	@echo "\033[1m Creating symlinks for CLAUDE.md and AGENTS.md...\033[0m"
	@ln -sf main/GENERAL.AGENTS.md ../CLAUDE.md
	@ln -sf main/GENERAL.AGENTS.md ../AGENTS.md
