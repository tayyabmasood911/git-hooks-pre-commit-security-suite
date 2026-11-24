# Enterprise Git Pre-Commit Security Suite

[![CI/CD Pipeline](https://github.com/tayyabmasood911/git-hooks-pre-commit-security-suite/actions/workflows/ci.yml/badge.svg)](https://github.com/tayyabmasood911/git-hooks-pre-commit-security-suite/actions)
[![Security Policy](https://img.shields.io/badge/Security-Policy-blue.svg)](SECURITY.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pre-Commit](https://img.shields.io/badge/pre--commit-v3.5%2B-blueviolet.svg)](https://pre-commit.com)
[![Gitleaks](https://img.shields.io/badge/Gitleaks-v8.18-brightgreen.svg)](https://github.com/gitleaks/gitleaks)

A turn-key enterprise pre-commit security suite engineered to eradicate hardcoded credentials, unencrypted private keys, vulnerable infrastructure-as-code configurations, and formatting regressions before they enter version control.

---

## Architectural Blueprint

The pre-commit engine intercepts developer `git commit` commands, executing isolated, parallel security and linting scanners over staged changes with sub-second feedback.

![Pre-Commit Architecture](docs/architecture.svg)

---

## Security Scanners & Hook Matrix

| Hook Identifier | Security Domain | Target Artifacts | Policy Enforcement |
|:---|:---|:---|:---|
| **`gitleaks`** | Secret Detection | Git staging diff, commits | Blocks API tokens, AWS keys, GitHub PATs, private keys. |
| **`detect-secrets`** | Entropy & Pattern Secrets | Polyglot source files | Baseline-aware scanning with `.secrets.baseline` filtering. |
| **`trivy-config`** | IaC Misconfiguration | Dockerfiles, K8s manifests | Scans for container root user, privileged mounts, insecure ports. |
| **`tflint`** | Terraform Linter | HCL Terraform code | Enforces AWS architectural best practices via `.tflint.hcl`. |
| **`yamllint`** | YAML Style & Syntax | CI/CD workflows, configs | Validates YAML syntax & indentation via `.yamllint.yml`. |
| **`detect-private-key`** | Key Leak Prevention | All files | Halts commits containing RSA, EC, DSA, or PGP private keys. |
| **`check-added-large-files`** | Repository Integrity | All binaries & assets | Rejects any uncompressed file exceeding 1MB (1024KB). |

---

## Developer Quick Start

### 1. One-Line Onboarding
```bash
# Clone the repository
git clone https://github.com/tayyabmasood911/git-hooks-pre-commit-security-suite.git
cd git-hooks-pre-commit-security-suite

# Run automated bootstrap installer
bash install-hooks.sh
```

### 2. Manual Installation
```bash
# Install pre-commit
pip install pre-commit

# Register hooks with local Git repository
pre-commit install --install-hooks
pre-commit install --hook-type commit-msg
pre-commit install --hook-type pre-push
```

### 3. Run Manual Security Audit
```bash
# Audit all tracked files in repository
pre-commit run --all-files

# Or run via convenience wrapper
bash scripts/run-security-hooks.sh
```

---

## Managing False Positives with `detect-secrets`

If a benign high-entropy string (e.g. test hash or fixture UUID) triggers a false-positive:

```bash
# Audit and update the baseline file
detect-secrets scan --update .secrets.baseline

# Stage the updated baseline
git add .secrets.baseline
```

---

## CI/CD Pipeline Mirroring

To guarantee defense-in-depth even if a developer circumvents local hooks, integrate the suite directly into GitHub Actions:

```yaml
name: Pre-Commit Security Audit
on: [push, pull_request]

jobs:
  pre-commit-gate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: '3.12'
      - name: Run Full Security Audit
        run: |
          pip install pre-commit
          pre-commit run --all-files --show-diff-on-failure
```

---

## Healthcheck & Verification

```bash
# Run automated unit test suite
python3 -m unittest discover -s tests -p "test_*.py"

# Verify environment and configuration validity
bash scripts/healthcheck.sh
```

---

## Security Governance & Disclosure

To report security vulnerabilities, secret scanner evasion techniques, or policy issues, review our [Responsible Disclosure Policy](SECURITY.md) or email **Tayyab Masood** at [tayyabmasood911@gmail.com](mailto:tayyabmasood911@gmail.com).

---

## License

Licensed under the MIT License. See [LICENSE](LICENSE) for details.
