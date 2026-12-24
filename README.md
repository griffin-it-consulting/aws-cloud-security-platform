<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.png" alt="AWS Cloud Security &amp; CSPM Platform" width="100%"></a>

# AWS Cloud Security & CSPM Platform

**Prioritize findings and show which missing facts could change the decision.**

[![Check status](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

AWS Architecture Series 05/07 &nbsp;·&nbsp; Engineering edition 1.0.0 &nbsp;·&nbsp; Architecture V3 &nbsp;·&nbsp; [Español](README.es.md)

[Architecture](#architecture) &nbsp;·&nbsp; [Local preview](#platform-dashboard--local-preview) &nbsp;·&nbsp; [Quick start](#quick-start) &nbsp;·&nbsp; [Commercial enquiries](#delivery-and-commercial-enquiries)

</div>

An inspectable AWS security platform with modular Terraform, a Python findings engine and an independent React dashboard. Normalize findings, inspect risk context, measure control coverage and review remediation proposals in a reproducible local workspace.

This engineering release includes working source code and a synthetic local sandbox. Terraform has been validated with mocked providers; deployment and live AWS integration remain unverified. The CLI deliberately blocks cloud assessment, plan and deployment. [Delivery status](IMPLEMENTATION-STATUS.md)

![Independent platform dashboard running locally with synthetic example findings — not the AWS Management Console](assets/dashboard.png)

<div align="center"><sub>Local preview with synthetic data. The project's own interface, not the AWS Management Console.</sub></div>

## Quick start

Use Python 3.10+, Node.js and npm from the repository root. Build and installation download public dependencies; no AWS credentials are needed.

**PowerShell**

```powershell
python -m venv .venv
.\.venv\Scripts\python.exe -m pip install -r requirements.lock
.\.venv\Scripts\python.exe -m security_platform validate
.\.venv\Scripts\python.exe -m security_platform build
.\.venv\Scripts\python.exe -m security_platform local
```

**Bash**

```bash
python3 -m venv .venv
.venv/bin/python -m pip install -r requirements.lock
.venv/bin/python -m security_platform validate
.venv/bin/python -m security_platform build
.venv/bin/python -m security_platform local
```

Open `http://127.0.0.1:8787`. Stop with Ctrl+C. The persistent synthetic database lives in `.local/security.db`. [CLI and verification](QUICKSTART.md)

## Business value

For cloud security teams, platform owners and consultants evaluating an inspectable security operations foundation. The local workflow connects findings, business context, control coverage and proposed response without requiring an AWS account.

| Team need | Delivered mechanism | Practical value |
| --- | --- | --- |
| Compare findings across sources | Normalized records, account/region scope and bounded queries | Review a consistent findings model and ownership context. |
| Prioritize with incomplete evidence | Weighted scoring, visible uncertainty and separate coverage metrics | Distinguish risk priority from the completeness of assessment. |
| Review response before execution | Local proposals, evidence exports and remediation simulation | Evaluate the response workflow before integrating real actions. |

The buyer retains control of accounts, data, security service activation and costs. This engineering edition supports local evaluation and implementation planning; live security operations require additional integration and acceptance.

**First evaluation scenario:** follow one synthetic finding from normalization through a response proposal and evidence export. Agree which evidence supports its priority and who reviews the action. [Pilot scope and deliverables](COMMERCIAL-BRIEF.md)

### How much of the risk score comes from missing context?

With only HIGH severity known, the default model gives a range of 30–90 and prioritizes at 90. The CSV and HTML exports list the missing factors so a reviewer can verify exposure, criticality and data sensitivity before acting.

**Run locally** · Python 3.10+ with [requirements.lock](requirements.lock) · [Implementation](security_platform/engine.py) · [Tests](tests/test_security.py)

```sh
python -m pytest -q tests/test_security.py -k "export_explains or complete_context"
```

## Architecture

![Cloud security architecture with a white canvas and clearly separated service responsibilities](architecture/diagrams/high-level.png)

[Editable architecture diagram](architecture/diagrams/high-level.svg)

Six independently configured stacks separate bootstrap, foundation, governance, detection, automation and reporting. Apply dependency order is **00 → 01 → 02 → 03 → 05 → 04**: automation consumes the reporting stack's table and notification outputs. The browser calls the authenticated API directly. [Architecture and boundaries](docs/ARCHITECTURE.md)

## Capabilities

- **Findings intelligence.** ASFF, an OCSF subset and selected direct service adapters; account and region boundaries; bounded pagination; optimistic writes; stale-event rejection and retry deduplication.
- **Explainable prioritization.** Weighted severity, exposure, business criticality and sensitivity. Missing context produces a visible score range and conservative priority.
- **Posture and coverage.** Explicit control inventory, freshness checks and separate coverage denominator. Suppressed failures remain failures.
- **Controlled response.** Local proposals bind action and resource hashes. Independent approval, expiry, drift detection and ownership routing protect simulated execution.
- **Infrastructure.** Security Hub CSPM, GuardDuty, Inspector, Access Analyzer, optional Macie, Config, CloudTrail, encrypted storage, queues and monitoring are represented in Terraform.
- **Evidence.** JSON, CSV and HTML exports, configuration validation, deterministic source packaging and a per-file SHA-256 manifest.

## Platform dashboard — local preview

**This is the project’s own React dashboard, not the AWS Management Console or an official AWS product interface.** The screenshot shows a local preview with synthetic example findings. This independent project is not affiliated with or endorsed by AWS.

The local dashboard supports findings, posture, proposal creation and reports. The cloud dashboard source implements authenticated findings reads and current-page export. Cloud posture inventory, cloud remediation and automatic report archival remain integration work. Synthetic fixtures are visibly labeled and excluded from the Lambda package.

## Profiles and integration

| Profile | Enabled detection configuration | Intended scope |
| --- | --- | --- |
| Starter | CSPM and Access Analyzer, with Config and CloudTrail | Initial security baseline |
| Professional | Starter plus GuardDuty and Inspector | Broader detection |
| Enterprise | Professional defaults, extensible account and region inputs | Buyer-reviewed governance |

All examples start in Development Mode. Macie is opt-in. Existing and external services require references and are not created by these modules. Organization enrollment and delegation are buyer prerequisites; the platform does not automatically change Organizations policies. Profiles are configuration presets, not evidence of deployed coverage.

## Security and assurance

**On every change:** GitHub Actions runs 40 Python tests, Ruff, the dashboard build and mock plans for six Terraform roots. [See the results](https://github.com/griffin-it-consulting/aws-cloud-security-platform/actions/workflows/checks.yml)

Read and processor Lambdas have separate roles. The API requires Cognito access tokens and an allowed security group. All authorized security groups currently share the configured fleet scope; this is an operator console, not a tenant-isolated SaaS service. Local identity is a development convenience and does not establish real separation of duties.

The recorded local run passed **38 Python tests**, Ruff, TypeScript/Vite compilation, a local browser workflow and mock plans across **six Terraform roots**. Checkov did not complete because its launcher failed; Trivy, Gitleaks, TFLint and OPA were not validated. Live AWS and Cognito integration remain untested. These checks do not establish deployment readiness, regulatory certification or parity with a commercial CNAPP. [Security](SECURITY.md) · [Validation](VALIDATION.md) · [Costs](COST-ESTIMATION.md)

## Repository map

<details>
<summary><b>Show the folders</b></summary>

| Path | Purpose |
| --- | --- |
| [terraform](terraform/) | Six stack roots, reusable modules, provider locks and mock tests |
| [security_platform](security_platform/) | Findings, scoring, persistence, exports, simulator and CLI |
| [application/frontend](application/frontend/) | React, TypeScript, Vite and Cognito client |
| [config](config/) / [profiles](profiles/) | Strict schema and selectable input presets |
| [tests](tests/) / [examples](examples/) | Behavioral tests and synthetic evidence |
| [docs](docs/) | Architecture, operations and integration boundaries |

</details>

## Delivery and commercial enquiries

[Download the engineering candidate](https://github.com/griffin-it-consulting/aws-cloud-security-platform/releases/tag/v1.0.0-engineering) · [Delivery status](IMPLEMENTATION-STATUS.md) · [License terms](LICENSE)

To scope an engagement, [contact Emanuel Gonzalez Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) with your intended use, existing environment and acceptance requirements. Licensing, implementation, pricing and support are agreed separately; no managed service or SLA is included by this repository.

[Compare the other portfolio solutions](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md)

<details>
<summary><b>What is included and what remains to be agreed</b></summary>

The engineering edition includes the Python findings engine, React dashboard, six Terraform roots, profiles, synthetic fixtures, tests and technical documentation.

| Included in this edition | Separate production acceptance |
| --- | --- |
| Local findings, scoring, posture and report workflows | Live source integration, coverage inventory and recovery tests |
| Hash-bound proposals and local remediation simulation | Authenticated approval, real remediation and audit integration |
| Terraform modules, provider locks and mock validation | Customer IAM, account onboarding and authorized deployment |
| Dashboard source, operating guides and checksum-based source archive | Scanner completion, licensing and support agreement |

**Evaluation path:** run the synthetic local workflow → review findings and coverage semantics → map account ownership and existing services → agree integration and acceptance milestones.

The archive includes a per-file SHA-256 manifest and outer checksum. Release assets are versioned snapshots. Public source availability grants no general use or redistribution license; commercial rights require a separate agreement.

</details>

## Author and credentials

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

← [04 Serverless SaaS](https://github.com/griffin-it-consulting/aws-serverless-saas-platform) &nbsp;·&nbsp; [Full series](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/README.en.md#aws-architecture-series) &nbsp;·&nbsp; [06 Intelligent FinOps](https://github.com/griffin-it-consulting/aws-intelligent-finops) →

</div>
