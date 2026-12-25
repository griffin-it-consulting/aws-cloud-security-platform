# Static scan findings

Checkov 3.2.495 reports **168 passed and 40 failed checks** on the Terraform code. Nothing is suppressed: every run in GitHub Actions prints the full list. A [baseline](../security/checkov-baseline.json) then rejects any finding that is not in this document.

The code has never been deployed to AWS. These findings must be fixed or accepted by the account owner before it is.

| Rule | Count | What it means | Decision before deployment |
| --- | ---: | --- | --- |
| CKV_AWS_68, CKV2_AWS_47 | 2 | CloudFront has no web application firewall. | AWS WAF has a recurring cost. Add it if the dashboard is reachable by the public. |
| CKV_AWS_174, CKV2_AWS_42 | 2 | CloudFront uses its default certificate, which does not enforce a minimum of TLS 1.2. | Provide your own domain and certificate. |
| CKV_AWS_86 | 1 | CloudFront does not store access logs. | Choose a log bucket and a retention period. Storage has a cost. |
| CKV_AWS_310 | 1 | There is no second origin if the first one fails. | Decide if the dashboard needs that availability. |
| CKV_AWS_374 | 1 | Access is not limited by country. | Restrict it if your users are in known countries. |
| CKV_AWS_259 | 1 | The HSTS header does not ask for browser preload. | Preload only applies to a domain you own. Decide it with your certificate. |
| CKV_AWS_145 | 1 | The dashboard bucket uses S3-managed keys, not a KMS key. | It holds only the public files of the interface. Use KMS if your policy requires it. |
| CKV_AWS_28 | 1 | Point-in-time recovery of the findings table is optional and off by default. | Turn it on if losing findings is not acceptable. It has a cost. |
| CKV_AWS_116, CKV_AWS_117, CKV_AWS_272 | 6 | The two Lambda functions have no dead-letter queue of their own, no VPC and no code signing. | Review each one. The functions only call AWS services. |
| CKV_AWS_50, CKV_AWS_173 | 4 | The two Lambda functions have no X-Ray tracing, and their variables use the AWS-managed key. | Enable tracing if you need it. Do not store secrets in variables. |
| CKV_AWS_338 | 3 | Logs are kept for less than one year. | Set the retention that your audit requires. |
| CKV_AWS_144 | 4 | Buckets are not replicated to another Region. | Replication duplicates storage. Decide it with your recovery objectives. |
| CKV_AWS_18 | 4 | Buckets do not record access logs. | Choose a central log bucket. |
| CKV2_AWS_61 | 1 | The dashboard bucket has no lifecycle rules. | Agree on how long to keep old versions. |
| CKV2_AWS_62 | 4 | Buckets do not send event notifications. | Only needed if another system must react to new files. |
| CKV2_AWS_64 | 1 | The state key relies on the default key policy. | Write a policy that names your administrators. |
| CKV2_AWS_3, CKV2_AWS_10, CKV2_AWS_48 | 3 | GuardDuty covers one account and Region, CloudTrail does not send to CloudWatch Logs, and Config does not record every resource type. | Decide coverage for each account. More coverage costs more. |

Trivy reports two of these same points as HIGH: the missing firewall and the S3-managed key.

Checkov cannot read six Terraform test files (`*.tftest.hcl`). They contain mock tests, not resources, and Terraform runs them separately.

The baseline lists the archive bucket under two names, `archive` and `archive[0]`, because Checkov uses either one depending on the run. It is counted once here.
