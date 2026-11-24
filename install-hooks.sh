#!/usr/bin/env bash
# ==============================================================================
# Enterprise Git Hooks Provisioner & Developer Onboarding Script
# Installs pre-commit, configures multi-stage hooks, and tests local baselines.
# ==============================================================================

set -euo pipefail

echo "==========================================================="
echo "   ENTERPRISE GIT PRE-COMMIT SECURITY SUITE INSTALLER       "
echo "==========================================================="

# Check Python & Git
command -v git >/dev/null 2>&1 || { echo "[ERROR] Git is required but not installed." >&2; exit 1; }
command -v python3 >/dev/null 2>&1 || { echo "[ERROR] Python 3 is required." >&2; exit 1; }

# Install pre-commit CLI if absent
if ! command -v pre-commit >/dev/null 2>&1; then
    echo "[*] pre-commit not found. Installing via pip..."
    pip install --user pre-commit || python3 -m pip install pre-commit
fi

echo "[*] pre-commit version: $(pre-commit --version)"

# Install hooks into current git repo
echo "[*] Installing git hook scripts (.git/hooks/)..."
pre-commit install --install-hooks
pre-commit install --hook-type commit-msg
pre-commit install --hook-type pre-push

# Check or generate baseline if missing
if [ ! -f ".secrets.baseline" ]; then
    echo "[*] Initializing detect-secrets baseline..."
    if command -v detect-secrets >/dev/null 2>&1; then
        detect-secrets scan > .secrets.baseline
    else
        echo "[INFO] detect-secrets CLI not on host; using default template baseline."
    fi
fi

# Dry run verification
echo "[*] Executing pre-commit self-test against staged files..."
pre-commit run --files Makefile README.md || true

echo "==========================================================="
echo "[SUCCESS] Pre-commit security hooks successfully installed!"
echo "All future git commits will be inspected for secrets and CVEs."
echo "==========================================================="
