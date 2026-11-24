# Security Policy

## Supported Versions

Only the security hooks and baselines maintained on `main` are supported.

| Version | Supported          |
|:--------|:------------------:|
| main    | :white_check_mark: |
| < main  | :x:                |

## Reporting a Security Issue or Secret Scanner Bypass

If you encounter a false negative, secret regex evasion, or hook bypass in this suite:

1. **Do not create public GitHub issues**.
2. Email maintainer **Tayyab Masood** at **tayyabmasood911@gmail.com** with the subject `[SECURITY] Pre-Commit Hook Evasion`.
3. Provide the sample payload or pattern that bypassed detection and the affected scanner tool.

All reported bypass vectors will be triaged and addressed within 48 hours.
