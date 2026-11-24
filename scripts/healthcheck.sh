#!/usr/bin/env bash
set -euo pipefail

echo "=== Git Hooks Security Suite Healthcheck ==="
python3 --version
python3 -c "import yaml; yaml.safe_load(open('.pre-commit-config.yaml'))"
python3 -c "import json; json.load(open('.secrets.baseline'))"

echo "[OK] Configuration files parsed successfully."
exit 0
