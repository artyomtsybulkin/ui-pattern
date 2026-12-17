# Runs the same command in every service. Type `make` to see the list.
SERVICES := $(notdir $(patsubst %/,%,$(wildcard services/*/)))
SVC ?= $(SERVICES)
TARGETS := setup gen lint test build
.PHONY: help $(TARGETS) run up down

help:
	@echo "make setup   install dependencies"
	@echo "make gen     generate code from contracts/"
	@echo "make lint    check code style"
	@echo "make test    run tests"
	@echo "make build   compile or package"
	@echo "make run SVC=api   start one service"
	@echo "make up / make down   start / stop everything in Docker"
	@echo "Add SVC=name to work on one service. Services: $(SERVICES)"

$(TARGETS):
	@set -e; for s in $(SVC); do echo "==> $$s: $@"; $(MAKE) --no-print-directory -C services/$$s $@; done

run:
	@if [ $(words $(SVC)) -ne 1 ]; then echo "Choose one service, for example: make run SVC=api"; exit 1; fi
	@$(MAKE) --no-print-directory -C services/$(SVC) run

up:
	docker compose --env-file .env -f deploy/compose.yaml up --build -d
down:
	docker compose --env-file .env -f deploy/compose.yaml down
