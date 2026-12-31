<img src="assets/banner.png" alt="Griffin IT Consulting™ · AWS SERIES 05 / 07 · Cloud Security Platform · Security alerts · SQS · Lambda · DynamoDB · Emanuel G. Michea" width="100%">

# Security alerts pipeline with SQS, Lambda and DynamoDB

[Español](README.es.md) · [![Checks](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

| | |
| --- | --- |
| **Problem** | Alerts from several services arrive repeated and without a clear priority |
| **What I built** | A queue that receives them, a function that normalizes them and scores their risk, and a dashboard to review them |
| **Technologies** | Terraform, SQS, Lambda, DynamoDB, API Gateway, Cognito, CloudFront, Python and TypeScript |
| **Result** | On AWS: 9 alerts sent, 9 stored and none failed |
| **Limit** | The alerts were fictitious. Security Hub and GuardDuty were not connected with real data |

<a id="tested-in-aws"></a>

## The AWS test

[![CloudShell confirms nine stored alerts, an empty error queue and a protected API](assets/evidence-1920/01-despliegue-y-pruebas.png)](assets/evidence-full-hd/01-despliegue-y-pruebas.png)

[Full HD · 1920 × 1080](assets/evidence-full-hd/01-despliegue-y-pruebas.png) · [No margins](assets/evidence-1920/01-despliegue-y-pruebas.png) · [Original](assets/aws-test/01-despliegue-y-pruebas.png) · [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png)

<details>
<summary>View all 7 screenshots and resolutions</summary>

The enlargements preserve the original content. The Full HD version adds margins to avoid cropping.

| Screenshot | Full HD | No margins | Original | 4K |
| --- | --- | --- | --- | --- |
| 01 · Security alert ingestion | [Full HD](assets/evidence-full-hd/01-despliegue-y-pruebas.png) | [1920 × 1111](assets/evidence-1920/01-despliegue-y-pruebas.png) | [Original](assets/aws-test/01-despliegue-y-pruebas.png) | [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png) |
| 02 · Stored findings | [Full HD](assets/evidence-full-hd/05-hallazgos-en-dynamodb.png) | [1920 × 1111](assets/evidence-1920/05-hallazgos-en-dynamodb.png) | [Original](assets/aws-test/05-hallazgos-en-dynamodb.png) | [4K](assets/aws-test-4k/05-hallazgos-en-dynamodb.png) |
| 03 · Amazon SQS queue status | [Full HD](assets/evidence-full-hd/04-colas-sqs.png) | [1920 × 1111](assets/evidence-1920/04-colas-sqs.png) | [Original](assets/aws-test/04-colas-sqs.png) | [4K](assets/aws-test-4k/04-colas-sqs.png) |
| 04 · Initial deployment errors | [Full HD](assets/evidence-full-hd/00-fallos-encontrados.png) | [1920 × 1111](assets/evidence-1920/00-fallos-encontrados.png) | [Original](assets/aws-test/00-fallos-encontrados.png) | [4K](assets/aws-test-4k/00-fallos-encontrados.png) |
| 05 · Processing and reads | [Full HD](assets/evidence-full-hd/03-funciones-lambda.png) | [1920 × 1111](assets/evidence-1920/03-funciones-lambda.png) | [Original](assets/aws-test/03-funciones-lambda.png) | [4K](assets/aws-test-4k/03-funciones-lambda.png) |
| 06 · Account activity log | [Full HD](assets/evidence-full-hd/06-auditoria-cloudtrail.png) | [1920 × 1111](assets/evidence-1920/06-auditoria-cloudtrail.png) | [Original](assets/aws-test/06-auditoria-cloudtrail.png) | [4K](assets/aws-test-4k/06-auditoria-cloudtrail.png) |
| 07 · Infrastructure cleanup | [Full HD](assets/evidence-full-hd/07-eliminado-y-comprobado.png) | [1920 × 1111](assets/evidence-1920/07-eliminado-y-comprobado.png) | [Original](assets/aws-test/07-eliminado-y-comprobado.png) | [4K](assets/aws-test-4k/07-eliminado-y-comprobado.png) |

[Test archive](docs/DETAILS.md#aws-4k)

</details>

On December 26, 2026 I created 82 resources and deleted them the same day. The API rejected a request without credentials (401), and the dashboard bucket could not be opened directly (403).

**The first attempt failed.** AWS rejected the alert topic policy and an EventBridge rule. Both are fixed and have tests. [Screenshot of the failures](assets/evidence-1920/00-fallos-encontrados.png) · [Record](VALIDATION.md#aws-test--2026-12-26)

<a id="architecture"></a>

## Path of an alert

![Nine synthetic findings entered SQS and reached DynamoDB through Lambda. The live event source and authenticated read path need separate validation.](assets/architecture-en.svg)

The test injected messages directly into SQS. Delivery failures and processing failures have separate queues.

[Open full size](assets/architecture-en.svg) · [Detailed views](architecture/diagrams/high-level.svg) · [Implementation](terraform/modules/automation/main.tf) · [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)

## Run it on your computer

You need Python 3.10 or later and Node.js. It uses sample alerts and does not connect to AWS.

```bash
git clone https://github.com/griffin-it-consulting/aws-cloud-security-platform.git
cd aws-cloud-security-platform
python3 -m venv .venv && .venv/bin/pip install -r requirements.lock
.venv/bin/python -m security_platform build
.venv/bin/python -m security_platform local
```

Open `http://127.0.0.1:8787`. [Windows instructions](docs/DETAILS.md#try-it)

## Technical decisions

1. **A queue between the alert and the function.** If Lambda fails, the message is retried up to five times and then moves to an error queue with an alarm. It is not lost silently.
2. **Risk is a range when data is missing.** A severe alert without context shows 30 to 90 and is ranked as 90. That is more honest than inventing an exact number.
3. **Each service states who manages it.** Many accounts already have Config or CloudTrail. Terraform does not create them again or import them on its own.

## What it covers and what comes next

Checkov went from 38 findings to 26. The fixes add tracing, encrypted variables, one year of logs and table recovery. The rest have [a written reason](docs/SCAN-FINDINGS.md). Those changes have only been tested with a simulated provider.

Still to do in AWS:

- Sign in to the dashboard with Cognito and see the alerts.
- Receive a real Security Hub alert.
- Work with more than one account.

Go deeper: [detail and screenshots](docs/DETAILS.md) · [architecture](docs/ARCHITECTURE.md) · [security](SECURITY.md)

[Evaluation license](LICENSE)

---

<a name="credentials"></a>
<p>
  <strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; <sub>Cloud Engineer</sub><br>
  <sub>
    <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/credentials/aws-developer-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AWS Certified Developer – Associate</a><br>
    <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/credentials/comptia-security-plus.png" height="30" width="30" align="middle" alt="">&nbsp;CompTIA Security+ ce</a><br>
    <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/credentials/amd-rocm-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AMD ROCm Certified Associate</a>
  </sub>
</p>
<p>
  <sub><a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/"><img src="assets/credentials/linkedin.svg" height="22" width="22" align="middle" alt="">&nbsp;LinkedIn</a>&nbsp;&nbsp;&nbsp;<a href="mailto:emanuelgm1998@gmail.com"><img src="assets/credentials/email.svg" height="19" width="19" align="middle" alt="">&nbsp;Email</a></sub>
</p>
