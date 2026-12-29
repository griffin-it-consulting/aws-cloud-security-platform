# Validation evidence

## AWS test — 2026-12-26

Commit `4902e91` was deployed with Terraform from AWS CloudShell in the author's own account, in us-east-1, then tested and deleted the same day. The test covered the six Terraform components with fictitious alerts. 82 resources were created and 82 deleted.

**Differences from the published code.** The test copy used local state and turned off the deletion protections so that everything could be removed. It also applied the two corrections described below and reserved no Lambda capacity, because the account limit was 10.

| What was tested | Result |
| --- | --- |
| Alerts | Nine fictitious alerts sent to the queue, nine stored and none failed |
| API | Rejected a request without credentials (401) |
| Dashboard | Served by CloudFront over HTTPS. Opening the bucket directly returned 403 |
| Audit | CloudTrail active |
| Removal | 82 resources created and 82 deleted |

The first attempt failed: AWS rejected the alert topic policy and an event rule. Both were corrected in the test copy, the deployment then finished, and this version includes the same corrections. It also lets you turn off the reserved Lambda capacity, which does not fit in new accounts, and declares a bucket encryption setting that left a permanent pending change. That last setting passes the simulated tests, but has not been applied in AWS.

**Not tested in AWS**

- Signing in with Cognito and seeing alerts in the cloud dashboard.
- Real alerts from Security Hub, GuardDuty, Inspector or Macie. The alerts went straight to the queue.
- Work across several accounts.

Customer-managed KMS keys stayed scheduled for deletion for seven days, the minimum AWS allows. The cost of the test was not measured. [Screenshots](README.md#tested-in-aws)

## Local checks — 2026-12-29

Twelve Checkov findings were fixed. Checkov 3.2.495 now reports 183 passed and 26 failed checks, all [documented](docs/SCAN-FINDINGS.md). The 40 Python tests and nine Terraform tests with a simulated provider passed on Windows. The new traces, encryption, retention, table recovery and bucket events have not been applied in AWS.

## Local checks — 2026-12-26

After fixing two findings, Checkov 3.2.495 reported 171 passed and 38 failed checks, all [documented](docs/SCAN-FINDINGS.md). The six Terraform mock plans passed on Windows, now with checks for the new key policy. These checks applied nothing to an AWS account.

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
| Live AWS, Cognito and cross-account integration | Not run on this date |

Browser checks exercised the local synthetic service. Mock Terraform tests validate schema and plan construction, not actual IAM delivery or AWS behavior. Open scanner findings and untested cloud integrations remain production acceptance blockers.

## Not implemented

- Cloud interfaces exist in source but were deployed only for the short test above. Sign-in and real alert sources have not been tested. The CLI blocks real assessment, plan and deployment commands.
- Cloud posture inventory, organization discovery and enrollment, real remediation and automated report archival.
- Production acceptance.
