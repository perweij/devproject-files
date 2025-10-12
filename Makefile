# Makefile for common development tasks
# Adjust these variables according to your project

.PHONY: help install test lint format clean build run docker-build docker-run all

# Default target
.DEFAULT_GOAL := help

# Variables
PYTHON := python3
PIP := pip3
PYTEST := pytest
DOCKER := docker
COMPOSE := docker compose

help: ## Show this help message
	@echo "Usage: make [target]"
	@echo ""
	@echo "Available targets:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-20s %s\n", $$1, $$2}'

install: ## Install project dependencies
	$(PIP) install -r requirements.txt

install-dev: ## Install development dependencies
	$(PIP) install -r requirements-dev.txt

venv: ## Create a virtual environment
	$(PYTHON) -m venv venv
	@echo "Virtual environment created. Activate with: source venv/bin/activate"

test: ## Run tests
	$(PYTEST) tests/

test-verbose: ## Run tests with verbose output
	$(PYTEST) -v tests/

test-coverage: ## Run tests with coverage report
	$(PYTEST) --cov=. --cov-report=html --cov-report=term tests/

lint: ## Run linters (flake8, pylint, mypy)
	@echo "Running flake8..."
	-flake8 .
	@echo "Running pylint..."
	-pylint src/
	@echo "Running mypy..."
	-mypy .

format: ## Format code with black and isort
	black .
	isort .

format-check: ## Check if code is formatted correctly
	black --check .
	isort --check-only .

type-check: ## Run type checking with mypy
	mypy .

clean: ## Remove build artifacts and cache files
	find . -type f -name '*.pyc' -delete
	find . -type d -name '__pycache__' -delete
	find . -type d -name '*.egg-info' -exec rm -rf {} +
	find . -type d -name '.pytest_cache' -exec rm -rf {} +
	find . -type d -name '.mypy_cache' -exec rm -rf {} +
	find . -type d -name '.ruff_cache' -exec rm -rf {} +
	find . -type d -name 'htmlcov' -exec rm -rf {} +
	find . -type f -name '.coverage' -delete
	rm -rf build/ dist/

build: clean ## Build the project
	$(PYTHON) -m build

run: ## Run the application (adjust as needed)
	$(PYTHON) main.py

docker-build: ## Build Docker image
	$(DOCKER) build -t myapp:latest .

docker-run: ## Run Docker container
	$(DOCKER) run -it --rm myapp:latest

docker-compose-up: ## Start services with docker-compose
	$(COMPOSE) up -d

docker-compose-down: ## Stop services with docker-compose
	$(COMPOSE) down

docker-compose-logs: ## View docker-compose logs
	$(COMPOSE) logs -f

docker-clean: ## Remove Docker containers and images
	$(DOCKER) system prune -af

pre-commit: ## Run pre-commit hooks on all files
	pre-commit run --all-files

pre-commit-install: ## Install pre-commit hooks
	pre-commit install

security-check: ## Run security checks with bandit
	bandit -r . -ll

dependency-check: ## Check for outdated dependencies
	$(PIP) list --outdated

update-deps: ## Update dependencies
	$(PIP) install --upgrade -r requirements.txt

all: clean lint test build ## Run all checks and build
