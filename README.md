<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.png" alt="AWS 05/07 · AWS Cloud Security &amp; CSPM Platform" width="100%"></a>

# AWS Cloud Security & CSPM Platform

**Can you trace a test finding from the queue to the database and verify access to the API?**

[![Check status](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

[Español](README.es.md) · [Test evidence (8)](#tested-in-aws) · [Architecture](#architecture) · [Try it](#try-it) · [Scope](#scope) · [Contact](#contact)

</div>

## Tested in AWS

DynamoDB recorded **9 of 9 test findings**. None reached the dead-letter queue.

26 Dec 2026 · AWS CloudShell · `us-east-1` · Base revision [`4902e91`](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/4902e91f7559e872cc348d8336ddd01b9850958c)

<p><a href="assets/aws-test/01-despliegue-y-pruebas.png">
  <picture>
    <source media="(max-width: 700px)" srcset="assets/evidence-mobile-en.svg">
    <img src="assets/evidence-en.svg" width="100%" alt="Test summary · DYNAMODB · 9 / 9 findings stored. Dead-letter queue 0 messages. API without credentials HTTP 401. Direct S3 access HTTP 403.">
  </picture>
</a></p>

[Original screenshot · 1305 × 755](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/01-despliegue-y-pruebas.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform) · [Validation record](VALIDATION.md#aws-test--2026-12-26)

<details>
<summary><b>View all 8 original screenshots</b></summary>

**01 · Finding ingestion and access checks**

[![CloudShell shows nine alerts submitted, nine DynamoDB records and zero messages in the dead-letter queue.](assets/aws-test/01-despliegue-y-pruebas.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/01-despliegue-y-pruebas.png)

[PNG · 1305 × 755](assets/aws-test/01-despliegue-y-pruebas.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform)

**02 · Nine test findings in DynamoDB**

[![Nine test findings in DynamoDB](assets/aws-test/05-hallazgos-en-dynamodb.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/05-hallazgos-en-dynamodb.png)

[PNG · 1305 × 755](assets/aws-test/05-hallazgos-en-dynamodb.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform/2)

**03 · Amazon SQS queues**

[![Amazon SQS queues](assets/aws-test/04-colas-sqs.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/04-colas-sqs.png)

[PNG · 1305 × 755](assets/aws-test/04-colas-sqs.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform/3)

**More screenshots**

- [Initial deployment errors](assets/aws-test/00-fallos-encontrados.png) · 1305 × 755
- [Dashboard on CloudFront, before sign-in](assets/aws-test/02-panel-en-cloudfront.png) · 1305 × 755
- [Lambda functions](assets/aws-test/03-funciones-lambda.png) · 1305 × 755
- [CloudTrail trail](assets/aws-test/06-auditoria-cloudtrail.png) · 1305 × 755
- [Resource cleanup and final checks](assets/aws-test/07-eliminado-y-comprobado.png) · 1305 × 755

</details>

- **Access** · The API returned 401 without credentials and S3 denied direct access with 403. [Record](VALIDATION.md#aws-test--2026-12-26)
- **Cleanup** · 82 resources created and 82 removed with Terraform. [Screenshot](assets/aws-test/07-eliminado-y-comprobado.png)
- **Security** · Dependencies and Terraform. The reference report documents 38 failed Checkov checks. [Scan](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171903) · [Findings](docs/SCAN-FINDINGS.md)

> **Test boundary.** Live alert sources and Cognito sign-in remain untested. [Scope](#scope)

<details>
<summary><b>Results and test conditions</b></summary>

**DynamoDB recorded all nine test alerts.** All nine synthetic alerts went directly to SQS. None reached the dead-letter queue. The API returned `401` without credentials. Live alert sources and Cognito sign-in were outside the test.

| What was tested | Result |
| --- | --- |
| Alerts | Nine fictitious alerts sent to the queue, nine stored and none failed |
| API | Rejected a request without credentials (401) |
| Dashboard | Served by CloudFront over HTTPS. Opening the bucket directly returned 403 |
| Audit | CloudTrail active |
| Removal | 82 resources created and 82 deleted |

The test used demo data in the author’s AWS account. The environment was taken down the same day. The validation record lists test-specific settings and cleanup details.

The first attempt failed on an SNS policy and an EventBridge rule. The run succeeded after fixes, with no Lambda concurrency reserved. Only mock tests covered the later S3 encryption change.

</details>

### GitHub Actions verification

[Automated checks](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171863) · [Security](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171903) · [b591774](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/b59177405d9ceab57381bb4119821e39741e1b22)

<details>
<summary><b>Reference run and methodology</b></summary>

**GitHub Actions** · [Engine, dashboard and six mock Terraform plans](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51960435189) · [561b897](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/561b897aee4905b71662be2c391bd9df10afa70a)

These checks deploy no resources. The CloudShell screenshot records a separate test.

</details>

## Architecture

![Tested ingestion · synthetic data. Amazon SQS → AWS Lambda → DynamoDB. API access · no credentials. Test client → API Gateway → HTTP 401.](assets/architecture-en.svg)

**Where did the ingestion test start?** Alerts entered directly through SQS. The run verified DynamoDB writes and an empty dead-letter queue. Live sources and authenticated reads still need testing.

**Next validation.** Trace a test finding from its source to the API and confirm that only an identity authorized for its account and region can read it.

[Architecture view](assets/architecture-en.svg) · [Source](terraform/modules/automation/main.tf) · [Integration](security_platform/lambda_handlers.py) · [Related screenshot](assets/aws-test/05-hallazgos-en-dynamodb.png)

The AWS design collects alerts from Security Hub, processes them with Lambda functions and stores them in DynamoDB. The dashboard reads them through an API that requires sign-in. The local demonstration uses the same engine, with fictitious data and a database on your computer.

[Architecture and limits](docs/ARCHITECTURE.md) · [Editable diagram](architecture/diagrams/high-level.svg) · [Overview](architecture/diagrams/high-level.png)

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

<details>
<summary><b>Problem, decisions and deliverables</b></summary>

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

</details>

## Try it

Build the local dashboard with synthetic findings and review how the risk score changes with the available context.

<details>
<summary><b>Run the local test step by step</b></summary>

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

</details>

## Scope

[Full validation record](VALIDATION.md) · Coverage, risks and open checks

<details>
<summary><b>Coverage, previous checks and limitations</b></summary>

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

</details>

## Contact

Select one source of findings and identify who can approve a response.

**[Request a review](https://griffin-it-consulting.github.io/?lang=en#contacto)** · [Email](mailto:emanuelgm1998@gmail.com)

[Proposed pilot](COMMERCIAL-BRIEF.md) · [Compare solutions](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md) · [Version 1.0.0 (pre-release)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/releases/tag/v1.0.0-engineering)

**License.** [Evaluation only](LICENSE). You may read the code and try it in order to evaluate it. Commercial use, production use and redistribution require a written agreement with the author. This is not an open source license.

Scope, price and support are agreed separately. This repository does not include a managed service or a service-level agreement (SLA). The project is independent and is not affiliated with or endorsed by AWS.

## Author

**Emanuel G.Michea** · [GitHub](https://github.com/griffin-it-consulting) · [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Griffin IT Consulting](https://griffin-it-consulting.github.io/?lang=en)

<p>
<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" alt="" height="30" align="middle">&nbsp; AWS Certified Developer – Associate</a><br>
<a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" alt="" height="30" align="middle">&nbsp; CompTIA Security+ ce</a><br>
<a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/amd-rocm-associate.png" alt="" height="30" align="middle">&nbsp; AMD ROCm Certified Associate</a>
</p>

<p>
<a href="https://www.credly.com/users/emanuel-gonzalez-michea/badges/credly"><img src="assets/credly.png" alt="Credly by Pearson" height="17" align="middle"></a>
</p>

---

<div align="center">

[04 · Serverless SaaS](https://github.com/griffin-it-consulting/aws-serverless-saas-platform) &nbsp; → &nbsp; **05 / 07** &nbsp; → &nbsp; [06 · Intelligent FinOps](https://github.com/griffin-it-consulting/aws-intelligent-finops)

</div>
