SHELL := /usr/bin/env bash

.PHONY: help validate lint test clean

help:
	@echo "Available commands:"
	@echo "  make validate  - Validate .pre-commit-config.yaml and JSON baseline"
	@echo "  make lint      - Run Python and shell syntax checks"
	@echo "  make test      - Execute automated test suite"
	@echo "  make clean     - Clean temporary Python cache files"

validate:
	python3 -c "import json, yaml; yaml.safe_load(open('.pre-commit-config.yaml')); yaml.safe_load(open('.yamllint.yml')); json.load(open('.secrets.baseline')); print('Configs valid.')"
	@if command -v pre-commit >/dev/null 2>&1; then pre-commit validate-config .pre-commit-config.yaml; else echo "[INFO] pre-commit CLI not installed; skipped validate-config."; fi

lint:
	python3 -m py_compile tests/test_validation.py
	bash -n install-hooks.sh scripts/run-security-hooks.sh scripts/healthcheck.sh

test:
	python3 -m pytest -v

clean:
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -exec rm -rf {} +
