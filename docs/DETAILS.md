# Security alerts pipeline on AWS

[Español](DETALLES.es.md)

> This page keeps the detail of the version tested on December 26, 2026. Later changes are in the [validation record](../VALIDATION.md). Start with the [README](../README.md) for a summary.

## Tested in AWS

DynamoDB recorded **9 of 9 test findings**. None reached the dead-letter queue.

26 Dec 2026 · AWS CloudShell · `us-east-1` · Base revision [`4902e91`](https://github.com/griffin-it-consulting/aws-cloud-security-platform/commit/4902e91f7559e872cc348d8336ddd01b9850958c)

<p><a href="../assets/aws-test-4k/01-despliegue-y-pruebas.png">
  <picture>
    <source media="(max-width: 700px)" srcset="../assets/evidence-mobile-en.svg">
    <img src="../assets/evidence-en.svg" width="100%" alt="Test summary · DYNAMODB · 9 / 9 findings stored. Dead-letter queue 0 messages. API without credentials HTTP 401. Direct S3 access HTTP 403.">
  </picture>
</a></p>

[Original screenshot · 1305 × 755](https://raw.githubusercontent.com/griffin-it-consulting/aws-cloud-security-platform/main/assets/aws-test/01-despliegue-y-pruebas.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform) · [Validation record](../VALIDATION.md#aws-test--2026-12-26)

<a id="aws-4k"></a>

### AWS screenshots in 4K

Enlarged to 3840 pixels wide using Lanczos interpolation. The original proportions and full frame are preserved. No generative AI was used. For source verification, use the original PNG.

| Screenshot | Original PNG | 4K enlargement |
| --- | --- | --- |
| Initial deployment errors | [1305 × 755](../assets/aws-test/00-fallos-encontrados.png) | [3840 × 2222](../assets/aws-test-4k/00-fallos-encontrados.png) |
| Finding ingestion and access checks | [1305 × 755](../assets/aws-test/01-despliegue-y-pruebas.png) | [3840 × 2222](../assets/aws-test-4k/01-despliegue-y-pruebas.png) |
| Dashboard on CloudFront, before sign-in | [1305 × 755](../assets/aws-test/02-panel-en-cloudfront.png) | [3840 × 2222](../assets/aws-test-4k/02-panel-en-cloudfront.png) |
| Lambda functions | [1305 × 755](../assets/aws-test/03-funciones-lambda.png) | [3840 × 2222](../assets/aws-test-4k/03-funciones-lambda.png) |
| Amazon SQS queues | [1305 × 755](../assets/aws-test/04-colas-sqs.png) | [3840 × 2222](../assets/aws-test-4k/04-colas-sqs.png) |
| Nine test findings in DynamoDB | [1305 × 755](../assets/aws-test/05-hallazgos-en-dynamodb.png) | [3840 × 2222](../assets/aws-test-4k/05-hallazgos-en-dynamodb.png) |
| CloudTrail trail | [1305 × 755](../assets/aws-test/06-auditoria-cloudtrail.png) | [3840 × 2222](../assets/aws-test-4k/06-auditoria-cloudtrail.png) |
| Resource cleanup and final checks | [1305 × 755](../assets/aws-test/07-eliminado-y-comprobado.png) | [3840 × 2222](../assets/aws-test-4k/07-eliminado-y-comprobado.png) |

<details>
<summary><b>View all 8 original screenshots</b></summary>

**01 · Finding ingestion and access checks**

[![CloudShell shows nine alerts submitted, nine DynamoDB records and zero messages in the dead-letter queue.](../assets/aws-test/01-despliegue-y-pruebas.png)](../assets/aws-test-4k/01-despliegue-y-pruebas.png)

[PNG · 1305 × 755](../assets/aws-test/01-despliegue-y-pruebas.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform)

**02 · Nine test findings in DynamoDB**

[![Nine test findings in DynamoDB](../assets/aws-test/05-hallazgos-en-dynamodb.png)](../assets/aws-test-4k/05-hallazgos-en-dynamodb.png)

[PNG · 1305 × 755](../assets/aws-test/05-hallazgos-en-dynamodb.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform/2)

**03 · Amazon SQS queues**

[![Amazon SQS queues](../assets/aws-test/04-colas-sqs.png)](../assets/aws-test-4k/04-colas-sqs.png)

[PNG · 1305 × 755](../assets/aws-test/04-colas-sqs.png) · [Cinema mode](https://griffin-it-consulting.github.io/?lang=en#evidence-cloud-security-platform/3)

**More screenshots**

- [Initial deployment errors](../assets/aws-test/00-fallos-encontrados.png) · 1305 × 755
- [Dashboard on CloudFront, before sign-in](../assets/aws-test/02-panel-en-cloudfront.png) · 1305 × 755
- [Lambda functions](../assets/aws-test/03-funciones-lambda.png) · 1305 × 755
- [CloudTrail trail](../assets/aws-test/06-auditoria-cloudtrail.png) · 1305 × 755
- [Resource cleanup and final checks](../assets/aws-test/07-eliminado-y-comprobado.png) · 1305 × 755

</details>

- **Access** · The API returned 401 without credentials and S3 denied direct access with 403. [Record](../VALIDATION.md#aws-test--2026-12-26)
- **Cleanup** · 82 resources created and 82 removed with Terraform. [Screenshot](../assets/aws-test/07-eliminado-y-comprobado.png)
- **Security** · Dependencies and Terraform. The reference report documents 38 failed Checkov checks. [Scan](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/52077171903) · [Findings](SCAN-FINDINGS.md)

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

![Nine synthetic findings entered SQS and reached DynamoDB through Lambda. The live event source and authenticated read path need separate validation.](../assets/architecture-en.svg)

**Where did the ingestion test start?** Alerts entered directly through SQS. The run verified DynamoDB writes and an empty dead-letter queue. Live sources and authenticated reads still need testing.

**Next validation.** Trace a test finding from its source to the API and confirm that only an identity authorized for its account and region can read it.

[Architecture view](../assets/architecture-en.svg) · [Source](../terraform/modules/automation/main.tf) · [Integration](../security_platform/lambda_handlers.py) · [Related screenshot](../assets/aws-test/05-hallazgos-en-dynamodb.png)

The AWS design collects alerts from Security Hub, processes them with Lambda functions and stores them in DynamoDB. The dashboard reads them through an API that requires sign-in. The local demonstration uses the same engine, with fictitious data and a database on your computer.

[Architecture and limits](ARCHITECTURE.md) · [Editable diagram](../architecture/diagrams/high-level.svg) · [Overview](../architecture/diagrams/high-level.png)

<details>
<summary><b>Technical details</b></summary>

- **Alerts.** ASFF format, a subset of OCSF and selected adapters. Scoped by account and Region, with duplicates removed.
- **Risk.** Severity, exposure, importance of the resource and data sensitivity.
- **Infrastructure.** Six Terraform stacks. Order: 00 → 01 → 02 → 03 → 05 → 04, because automation uses the reporting table.
- **Services.** Security Hub CSPM, GuardDuty, Inspector, Access Analyzer, Config, CloudTrail and optional Macie.
- **Profiles.** `starter` enables CSPM, Access Analyzer, Config and CloudTrail. `professional` and `enterprise` add GuardDuty and Inspector. They are starting configurations, not proof of coverage.

| Folder | Contents |
| --- | --- |
| [security_platform](../security_platform/) | Alerts, scoring, storage, simulator and command line |
| [application/frontend](../application/frontend/) | React and TypeScript dashboard |
| [terraform](../terraform/) | Six stacks, modules and simulated tests |
| [config](../config/) / [profiles](../profiles/) | Schema and starting configurations |
| [tests](../tests/) / [examples](../examples/) | Tests and fictitious data |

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

![Local dashboard with fictitious alerts](../assets/dashboard.png)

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

[All commands](../QUICKSTART.md)

</details>

## Scope

[Full validation record](../VALIDATION.md) · Coverage, risks and open checks

<details>
<summary><b>Coverage, previous checks and limitations</b></summary>

**This is a demonstration with fictitious data.** The accounts, alerts and reviewers are examples. They do not come from a client, and this repository reports no client results.

**What was checked.** On 25 December 2026, GitHub Actions passed:

- [40 Python tests and six Terraform tests](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879050), the latter with a simulated AWS provider, and the dashboard build.
- The Linux installation instructions, up to checking that the dashboard answers.
- [The scan for secrets and for vulnerabilities](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/runs/51781879055) in the dependencies.

The same checks run on every change.

**What is still open.** Checkov, a security scanner for Terraform, records 171 passed checks and 38 failed ones, now [26](SCAN-FINDINGS.md), explained one by one. The automated check shows all of them and fails if a new one appears. TFLint and OPA have not been validated.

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

**Costs and safety.** Running it on your computer creates no AWS charges. Deploying it would create charges in each account and Region, and there is no verified monthly estimate: read the [cost guide](../COST-ESTIMATION.md) and the [security notes](../SECURITY.md) first. Use only fictitious data or data with nothing sensitive in it.

</details>
