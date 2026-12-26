<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.png" alt="AWS Cloud Security &amp; CSPM Platform" width="100%"></a>

# AWS Cloud Security & CSPM Platform

**Decide which AWS security alert to handle first, and who approves the fix, with evidence you can review.**

[![Check status](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

[Try it](#try-it) &nbsp;·&nbsp; [Architecture](#architecture) &nbsp;·&nbsp; [Scope](#scope) &nbsp;·&nbsp; [Contact](#contact) &nbsp;·&nbsp; [Español](README.es.md)

</div>

## The problem

AWS security tools can produce a lot of alerts. Your team has to decide where to start, and needs answers:

- Which alert comes first, and why?
- Which part of the account was reviewed, and what was never assessed?
- Who approves a fix before it is applied?
- What evidence is left for an audit?

A long list of alerts with no priority and no owner does not reduce risk.

## What this demonstration delivers

It is a worked example, using fictitious alerts, of how to rank, explain and approve security responses before changing anything in AWS.

| Question | What you can look at |
| --- | --- |
| What comes first? | A list ranked by risk, with an explanation of each score |
| What is still unknown? | A visible risk range when there is not enough context |
| What was assessed? | Coverage and results kept apart: what was not reviewed does not count as passed |
| Who approves? | Fix proposals with a second reviewer, expiry and change detection (simulated) |
| What is recorded? | Export to JSON, CSV and HTML |

![Local dashboard with fictitious alerts](assets/dashboard.png)

<div align="center"><sub>The demonstration's own dashboard, with fictitious data. It is not the AWS console.</sub></div>

## Try it

Everything here runs on your computer. You need Git, Python 3.10 or later, Node.js and npm. No AWS account is needed and nothing is created in AWS.

**Windows (PowerShell)**

```powershell
git clone https://github.com/griffin-it-consulting/aws-cloud-security-platform.git
cd aws-cloud-security-platform
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.lock
.\.venv\Scripts\python.exe -m security_platform build
.\.venv\Scripts\python.exe -m security_platform local
```

**Linux (Bash)**

```bash
git clone https://github.com/griffin-it-consulting/aws-cloud-security-platform.git
cd aws-cloud-security-platform
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.lock
.venv/bin/python -m security_platform build
.venv/bin/python -m security_platform local
```

Open `http://127.0.0.1:8787` and stop the dashboard with Ctrl+C.

**What to look at.** A high-severity alert with no other context shows a risk of 30 to 90 and is ranked as 90. The range shows what still has to be found out: whether it is exposed to the Internet, how important the resource is and what data it holds.

[All commands](QUICKSTART.md)

## Architecture

![Security architecture: detection, processing, storage, API and dashboard](architecture/diagrams/high-level.png)

The AWS design collects alerts from Security Hub, processes them with Lambda functions and stores them in DynamoDB. The dashboard reads them through an API that requires sign-in. The local demonstration uses the same engine, with fictitious data and a database on your computer.

[Architecture and limits](docs/ARCHITECTURE.md) · [Editable diagram](architecture/diagrams/high-level.svg)

<details>
<summary><b>Technical details</b></summary>

- **Alerts.** ASFF format, a subset of OCSF and selected adapters. Scoped by account and Region, with duplicates removed.
- **Risk.** Severity, exposure, importance of the resource and data sensitivity.
- **Infrastructure.** Six Terraform stacks. Order: 00 → 01 → 02 → 03 → 05 → 04, because automation uses the reporting table.
- **Services.** Security Hub CSPM, GuardDuty, Inspector, Access Analyzer, Config, CloudTrail and optional Macie.
- **Profiles.** `starter` enables CSPM, Access Analyzer, Config and CloudTrail. `professional` and `enterprise` add GuardDuty and Inspector. They are starting configurations, not proof of coverage.

| Folder | Contents |
| --- | --- |
| [security_platform](security_platform/) | Alerts, scoring, storage, simulator and command line |
| [application/frontend](application/frontend/) | React and TypeScript dashboard |
| [terraform](terraform/) | Six stacks, modules and simulated tests |
| [config](config/) / [profiles](profiles/) | Schema and starting configurations |
| [tests](tests/) / [examples](examples/) | Tests and fictitious data |

</details>

## Tested in AWS

On 26 December 2026 this code was deployed in the author's own AWS account, tested and deleted the same day. The test covered the six Terraform components with fictitious alerts. It used fictitious data and is not a client project.

| What was tested | Result |
| --- | --- |
| Alerts | Nine fictitious alerts sent to the queue, nine stored and none failed |
| API | Rejected a request without credentials (401) |
| Dashboard | Served by CloudFront over HTTPS. Opening the bucket directly returned 403 |
| Audit | CloudTrail active |
| Removal | 82 resources created and 82 deleted |

**What the test corrected.** The first attempt failed: AWS rejected the alert topic policy and an event rule. Both were corrected in the test copy, the deployment then finished, and this version includes the same corrections. It also lets you turn off the reserved Lambda capacity, which does not fit in new accounts, and declares a bucket encryption setting that left a permanent pending change. That last setting passes the simulated tests, but has not been applied in AWS.

![Deployment and tests after the corrections](assets/aws-test/01-despliegue-y-pruebas.png)

<div align="center"><sub>Deployment and tests after the corrections</sub></div>

<details>
<summary><b>All the console screenshots (8)</b></summary>

The console is in Spanish. Grey boxes hide the account number and user.

![First attempt: the two failures found](assets/aws-test/00-fallos-encontrados.png)

<div align="center"><sub>First attempt: the two failures found</sub></div>

![Dashboard on CloudFront, before sign-in](assets/aws-test/02-panel-en-cloudfront.png)

<div align="center"><sub>Dashboard on CloudFront, before sign-in</sub></div>

![Lambda functions](assets/aws-test/03-funciones-lambda.png)

<div align="center"><sub>Lambda functions</sub></div>

![SQS queues](assets/aws-test/04-colas-sqs.png)

<div align="center"><sub>SQS queues</sub></div>

![Nine fictitious alerts in DynamoDB](assets/aws-test/05-hallazgos-en-dynamodb.png)

<div align="center"><sub>Nine fictitious alerts in DynamoDB</sub></div>

![CloudTrail trail](assets/aws-test/06-auditoria-cloudtrail.png)

<div align="center"><sub>CloudTrail trail</sub></div>

![Everything deleted](assets/aws-test/07-eliminado-y-comprobado.png)

<div align="center"><sub>Everything deleted</sub></div>

</details>

It worked during a short test. That does not make it ready for production. [Conditions and full record](VALIDATION.md#aws-test--2026-12-26)

## Scope

**This is a demonstration with fictitious data.** The accounts, alerts and reviewers are examples. They do not come from a client, and this repository reports no client results.

**What was checked.** On 25 December 2026, GitHub Actions passed:

- [40 Python tests and six Terraform tests](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879050), the latter with a simulated AWS provider, and the dashboard build.
- The Linux installation instructions, up to checking that the dashboard answers.
- [The scan for secrets and for vulnerabilities](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879055) in the dependencies.

The same checks run on every change.

**What is still open.** Checkov, a security scanner for Terraform, records 171 passed checks and [38 failed ones](docs/SCAN-FINDINGS.md), explained one by one. The automated check shows all of them and fails if a new one appears. TFLint and OPA have not been validated.

**What has not been tested in AWS**

- Signing in with Cognito and seeing alerts in the cloud dashboard.
- Real alerts from Security Hub, GuardDuty, Inspector or Macie. The alerts went straight to the queue.
- Work across several accounts.

The tool itself still blocks cloud assessment, planning and deployment: the test ran Terraform directly.

**Other limits**

- Fixes are simulated. It does not modify resources.
- It does not discover the accounts of an organization or build the cloud control inventory.
- Authorized groups share the configured accounts. It does not separate clients from each other.
- The AWS configuration defaults to the CloudFront certificate, with no web application firewall (WAF), and point-in-time database recovery is optional.
- It is not a certification or a monitoring service, and does not replace an audit.

**Costs and safety.** Running it on your computer creates no AWS charges. Deploying it would create charges in each account and Region, and there is no verified monthly estimate: read the [cost guide](COST-ESTIMATION.md) and the [security notes](SECURITY.md) first. Use only fictitious data or data with nothing sensitive in it.

[Full validation record](VALIDATION.md)

## Contact

**Next step: a security review of your AWS account.** It can start with a single source of alerts. The result can be a prioritized list of risks, each with an explanation and a proposed owner. [Contact Emanuel González Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) and say which security tools you use, how many accounts and Regions you have and which decision you want to improve.

Scope, price and support are agreed separately. This repository does not include a managed service or a service-level agreement (SLA). The project is independent and is not affiliated with or endorsed by AWS.

[Proposed pilot](COMMERCIAL-BRIEF.md) · [Compare the AWS demonstrations](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md) · [Version 1.0.0 (pre-release)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/releases/tag/v1.0.0-engineering)

**License.** [Evaluation only](LICENSE). You may read the code and try it in order to evaluate it. Commercial use, production use and redistribution require a written agreement with the author. This is not an open source license.

## Author

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

More demonstrations: [Secure Cloud Foundation](https://github.com/griffin-it-consulting/aws-secure-cloud-foundation) &nbsp;·&nbsp; [DevSecOps Platform](https://github.com/griffin-it-consulting/aws-devsecops-platform) &nbsp;·&nbsp; [View all](https://github.com/griffin-it-consulting)

</div>
