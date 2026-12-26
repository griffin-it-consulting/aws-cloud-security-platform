# Validation evidence

## Local checks — 2026-12-26

After fixing two findings, Checkov 3.2.495 reported 171 passed and 38 failed checks, all [documented](docs/SCAN-FINDINGS.md). The six Terraform mock plans passed on Windows, now with checks for the new key policy. Nothing was applied to an AWS account.

## Hosted checks — 2026-12-25

On Ubuntu:

- [Checks](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879050): 40 Python tests, Ruff, configuration validation, the dashboard build and six Terraform mock plans passed. The README instructions for Linux completed on a clean runner and the dashboard answered.
- [Security](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879055): Gitleaks, actionlint, pip-audit and Trivy (npm dependencies) reported no findings. Checkov reported 168 passed and 40 failed checks, all [documented](docs/SCAN-FINDINGS.md).

## Hosted checks — 2026-12-24

[GitHub Actions run](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51613914336) on Ubuntu: 40 Python tests, Ruff, configuration validation, the dashboard build and six Terraform mock plans passed.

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
| Checkov | Not completed locally; see the hosted checks above |
| TFLint, OPA | Not validated in this release |
| Live AWS, Cognito and cross-account integration | Not run |

Browser checks exercised the local synthetic service. Mock Terraform tests validate schema and plan construction, not actual IAM delivery or AWS behavior. Open scanner findings and untested cloud integrations remain production acceptance blockers.

## Not implemented

- Cloud interfaces exist in source but have not been deployed or integration-tested. The CLI blocks real assessment, plan and deployment commands.
- Cloud posture inventory, organization discovery and enrollment, real remediation and automated report archival.
- Production acceptance.
