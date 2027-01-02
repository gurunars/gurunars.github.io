COMPOSE = podman compose
RUN = $(COMPOSE) run --rm --no-deps app

.PHONY: install start build build-docs test lint fmt sh stop

install:
	$(RUN) install

start: install
	@echo ""
	@echo "  Portfolio: http://portfolio.localhost:8088"
	@echo "  Storybook: http://storybook.localhost:8088"
	@echo "  Admin:     http://admin.localhost:8088"
	@echo ""
	$(COMPOSE) up proxy devsite storybook admin

build: install
	$(RUN) build

build-docs: install
	$(RUN) build-docs

test: install
	$(RUN) typecheck
	$(RUN) test

lint: install
	$(RUN) lint

fmt: install
	$(RUN) fmt

sh:
	$(COMPOSE) run --rm --no-deps --entrypoint sh app

stop:
	$(COMPOSE) down
