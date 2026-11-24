#!/usr/bin/env bash
set -euo pipefail

echo "[*] Executing full security hook audit across all files..."
pre-commit run --all-files --show-diff-on-failure
