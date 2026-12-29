<img src="assets/banner.png" alt="Security alerts pipeline with SQS and Lambda. Emanuel G. Michea, Cloud Engineer" width="100%">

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

[![CloudShell confirms nine stored alerts, an empty error queue and a protected API](assets/aws-test/01-despliegue-y-pruebas.png)](assets/aws-test/01-despliegue-y-pruebas.png)

On December 26, 2026 I created 82 resources and deleted them the same day. The API rejected a request without credentials (401), and the dashboard bucket could not be opened directly (403).

**The first attempt failed.** AWS rejected the alert topic policy and an EventBridge rule. Both are fixed and have tests. [Screenshot of the failures](assets/aws-test/00-fallos-encontrados.png) · [Record](VALIDATION.md#aws-test--2026-12-26)

<a id="architecture"></a>

## Path of an alert

```mermaid
flowchart LR
    F["9 fictitious<br/>alerts"] --> Q["SQS"]
    Q --> L["Lambda"]
    L --> D[("DynamoDB")]
    Q --> X["Error queue: 0"]
    API["API with JWT"] -.-> D
    W["Dashboard on<br/>CloudFront"]
    S["Security Hub<br/>and GuardDuty"] -.-> EB["EventBridge"]
    EB -.-> Q
    C["Cognito sign-<br/>in"] -.-> W
    W -.-> API
    classDef pending stroke-dasharray: 5 5
    class S,C pending
```

Solid arrows were checked in AWS, with alerts sent straight to the queue. Dashed ones are in Terraform, but that path was not tested end to end.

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

---

Personal project by **Emanuel G. Michea**, Cloud Engineer. [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Email](mailto:emanuelgm1998@gmail.com) · [Evaluation license](LICENSE)
