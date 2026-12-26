# AWS Cloud Security & CSPM — proposed pilot

[Español](COMMERCIAL-BRIEF.es.md) · [See the demonstration](README.md) · [Compare the AWS demonstrations](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.md)

For teams that receive AWS security alerts and do not know which ones to handle first.

## What the pilot helps you decide

**Which alert goes first, why, and who approves the fix?**

1. We choose one source of alerts and one account.
2. We review what each alert includes and what is still unknown.
3. We order the alerts by risk and explain each score.
4. We prepare a fix proposal and define who must approve it.

## What you receive

| Deliverable | It is complete when |
| --- | --- |
| Prioritized list | Each alert has an explained score and a proposed owner |
| List of missing data | Anything not evaluated is listed apart and does not count as passed |
| Fix proposal | It names the resource, the action, the risk and who approves |

These are proposed deliverables. Final scope, price and dates are agreed in writing before work starts.

## What I need from you

- Sample alerts without sensitive information.
- The accounts, Regions and security tools you use.
- The person who handles the alerts.

Do not send passwords, access keys or customer data. You keep control of your accounts and authorize every change.

## What is tested and what is not

The score, the dashboard and the simulated approval work locally with fictional alerts, and 40 Python tests pass in GitHub Actions. The infrastructure was deployed once in the author's AWS account, tested with fictional alerts and deleted. It has not been connected to real alerts. Checkov keeps [38 documented findings](docs/SCAN-FINDINGS.md) in the Terraform code. [Validation record](VALIDATION.md)

## What is not included

Connecting your accounts, applying real fixes and continuous monitoring. They need their own scope and tests in your environment. The pilot does not replace an audit.

The pilot does not guarantee savings or compliance with a standard, and it does not include ongoing support or a service-level agreement (SLA). Charges from AWS and other providers belong to the account owner. Commercial use of the code requires a separate agreement.

## Next step

[Contact Emanuel González Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) and include which security tools you use, how many accounts and Regions you have and which decision you want to improve.
