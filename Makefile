COMPOSE=docker compose

TARGET ?= .
BASE_DIR := $(TARGET)

SERVICES := $(shell find $(BASE_DIR)/* -maxdepth 2 -type f -name 'docker-compose.yml' -exec dirname {} \;)


.PHONY: up down restart status pull list

up:
	@for dir in $(SERVICES); do \
		echo "🔼 Starting $$dir..."; \
		cd $$dir && $(COMPOSE) up -d && cd -; \
	done

down:
	@for dir in $(SERVICES); do \
		echo "⏹️ Stopping $$dir..."; \
		cd $$dir && $(COMPOSE) down && cd -; \
	done

restart:
	@make down TARGET=$(TARGET)
	@make up TARGET=$(TARGET)

status:
	@for dir in $(SERVICES); do \
		echo "Status of $$dir:"; \
		cd $$dir && $(COMPOSE) ps && cd -; \
	done

pull:
	@for dir in $(SERVICES); do \
		echo "Pulling images for $$dir..."; \
		cd $$dir && $(COMPOSE) pull && cd -; \
	done

list:
	@echo "📁 Available service folders in $(BASE_DIR):"
	@for dir in $(SERVICES); do echo "  - $$dir"; done
