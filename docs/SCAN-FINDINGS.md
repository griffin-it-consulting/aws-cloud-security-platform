# Static scan findings

Checkov 3.2.495 reports **183 passed and 26 failed checks** on the Terraform code. Nothing is suppressed: every run in GitHub Actions prints the full list. A [baseline](../security/checkov-baseline.json) then rejects any finding that is not in this document.

The code was deployed to AWS only for a [short test](../VALIDATION.md#aws-test--2026-12-26). These findings must be fixed or accepted by the account owner before any real use.

| Rule | Count | What it means | Decision before deployment |
| --- | ---: | --- | --- |
| CKV_AWS_68, CKV2_AWS_47 | 2 | CloudFront has no web application firewall. | AWS WAF has a recurring cost. Add it if the dashboard is reachable by the public. |
| CKV_AWS_174, CKV2_AWS_42 | 2 | CloudFront uses its default certificate, which does not enforce a minimum of TLS 1.2. | Provide your own domain and certificate. |
| CKV_AWS_86 | 1 | CloudFront does not store access logs. | Choose a log bucket and a retention period. Storage has a cost. |
| CKV_AWS_310 | 1 | There is no second origin if the first one fails. | Decide if the dashboard needs that availability. |
| CKV_AWS_374 | 1 | Access is not limited by country. | Restrict it if your users are in known countries. |
| CKV_AWS_259 | 1 | The HSTS header does not ask for browser preload. | Preload only applies to a domain you own. Decide it with your certificate. |
| CKV_AWS_145 | 1 | The dashboard bucket uses S3-managed keys, not a KMS key. | It holds only the public files of the interface. Use KMS if your policy requires it. |
| CKV_AWS_116, CKV_AWS_117, CKV_AWS_272 | 6 | The two Lambda functions have no dead-letter queue of their own, no VPC and no code signing. | Dead letters: the alert queue already has its own, and the API function is called directly. VPC: the functions only call AWS services, so a VPC would add cost without isolating data. Code signing: needs a signing profile owned by the account. |
| CKV_AWS_144 | 4 | Buckets are not replicated to another Region. | Replication duplicates storage. Decide it with your recovery objectives. |
| CKV_AWS_18 | 4 | Buckets do not record access logs. | Needs one more bucket, outside this project, with its own retention. Choose a central log bucket. |
| CKV2_AWS_3, CKV2_AWS_10, CKV2_AWS_48 | 3 | GuardDuty covers one account and Region, CloudTrail does not send to CloudWatch Logs, and Config does not record every resource type. | Decide coverage for each account. More coverage costs more. |

Trivy reports two of these same points as HIGH: the missing firewall and the S3-managed key.

Checkov cannot read six Terraform test files (`*.tftest.hcl`). They contain mock tests, not resources, and Terraform runs them separately.

The baseline lists the archive bucket under two names, `archive` and `archive[0]`, because Checkov uses either one depending on the run. It is counted once here.

## Fixed on 29 December 2026

Twelve findings were fixed. They pass the simulated tests and have not been applied in AWS:

- **CKV_AWS_50:** Both functions send traces to X-Ray.
- **CKV_AWS_173:** Their variables use the platform KMS key.
- **CKV_AWS_338:** Function and API logs are kept for 365 days. Lower it with `log_retention_days`.
- **CKV_AWS_28:** The findings table can be restored to any point in the last 35 days. Turn it off with `enable_pitr`.
- **CKV2_AWS_62:** The four buckets send object events to EventBridge. No rule consumes them yet.

Traces, longer log retention, table recovery and extra KMS requests are charged by use. Check current prices before deployment.

## Fixed on 26 December 2026

Two findings were fixed because the change adds no AWS charge:

- **CKV2_AWS_64:** The state key has an explicit policy. It gives the same access as the AWS default: the account controls the key through IAM.
- **CKV2_AWS_61:** The dashboard bucket now deletes old versions of its files after 90 days. Current files are kept.

The remaining findings add cost, or need a decision only the account owner can make, such as a domain, the allowed countries or log retention.
