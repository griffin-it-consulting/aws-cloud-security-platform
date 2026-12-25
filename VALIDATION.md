# Validation evidence

## Hosted checks — 2026-12-24

[GitHub Actions run](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51613914336) on Ubuntu: 40 Python tests, Ruff, configuration validation, the dashboard build and six Terraform mock plans passed. The security scanners listed below are not part of that run.

## Local checks — 2026-12-09

| Check | Observed result |
| --- | --- |
| Python behavioral suite | 38 passed |
| Ruff | Passed |
| TypeScript and Vite production build | Passed |
| npm installation audit | 0 reported vulnerabilities at installation time |
| Six Terraform roots | Initialized without backend, validated and mock plans passed |
| Local Chrome flow | Findings → detail → proposal → reports passed |
| Local dashboard visual inspection | Desktop screenshot reviewed |
| Checkov | Not completed: installed launcher failed to import its module |
| Trivy, Gitleaks, TFLint, OPA | Not validated in this release |
| Live AWS, Cognito and cross-account integration | Not run |
| Native Linux installation | Not run |

Browser checks exercised the local synthetic service. Mock Terraform tests validate schema and plan construction, not actual IAM delivery or AWS behavior. Scanner gaps and untested cloud integrations remain production acceptance blockers.

## Not implemented

- Cloud interfaces exist in source but have not been deployed or integration-tested. The CLI blocks real assessment, plan and deployment commands.
- Cloud posture inventory, organization discovery and enrollment, real remediation and automated report archival.
- Production acceptance.
