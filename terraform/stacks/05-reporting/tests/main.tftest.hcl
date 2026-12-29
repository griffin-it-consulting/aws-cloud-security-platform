mock_provider "aws" {}
variables {
  account_id       = "000000000000"
  region           = "us-east-1"
  kms_key_arn      = "arn:aws:kms:us-east-1:000000000000:key/00000000-0000-0000-0000-000000000000"
  allowed_accounts = ["000000000000"]
}
run "mock_plan" {
  command = plan
}
run "alert_topic_policy" {
  command = plan
  module { source = "../../modules/reporting" }
  variables {
    name                 = "synthetic"
    lambda_zip           = "../../../build/lambda.zip"
    reserved_concurrency = -1
  }
  override_resource {
    target          = aws_sns_topic.alerts
    override_during = plan
    values          = { arn = "arn:aws:sns:us-east-1:000000000000:synthetic-alerts" }
  }
  assert {
    condition     = alltrue([for s in jsondecode(aws_sns_topic_policy.alerts.policy).Statement : !strcontains(jsonencode(s.Action), "*")])
    error_message = "SNS rejects wildcard actions in a topic policy."
  }
  assert {
    condition     = length(distinct([for s in jsondecode(aws_sns_topic_policy.alerts.policy).Statement : s.Sid])) == 2
    error_message = "Each statement of the topic policy needs its own Sid."
  }
  assert {
    condition     = aws_lambda_function.reader.reserved_concurrent_executions == -1
    error_message = "Accounts with a low concurrency limit must be able to reserve none."
  }
  assert {
    condition     = aws_lambda_function.reader.tracing_config[0].mode == "Active" && aws_lambda_function.reader.kms_key_arn == var.kms_key_arn
    error_message = "The function must be traced and its variables encrypted with the platform key."
  }
  assert {
    condition     = aws_dynamodb_table.findings.point_in_time_recovery[0].enabled && aws_cloudwatch_log_group.reader.retention_in_days == 365 && aws_cloudwatch_log_group.api.retention_in_days == 365
    error_message = "Findings must be recoverable and logs kept for a year by default."
  }
}
