mock_provider "aws" {}
variables {
  account_id       = "000000000000"
  region           = "us-east-1"
  kms_key_arn      = "arn:aws:kms:us-east-1:000000000000:key/00000000-0000-0000-0000-000000000000"
  allowed_accounts = ["000000000000"]
  table_name       = "synthetic-findings"
  table_arn        = "arn:aws:dynamodb:us-east-1:000000000000:table/synthetic-findings"
}
run "mock_plan" {
  command = plan
}
run "event_bus_target" {
  command = plan
  module { source = "../../modules/automation" }
  variables {
    name       = "synthetic"
    lambda_zip = "../../../build/lambda.zip"
  }
  assert {
    condition     = length(aws_cloudwatch_event_target.forward.retry_policy) == 0
    error_message = "EventBridge rejects a retry policy on an event bus target."
  }
  assert {
    condition     = aws_lambda_function.processor.reserved_concurrent_executions == 5
    error_message = "The processor must reserve concurrency by default."
  }
  assert {
    condition     = aws_lambda_function.processor.tracing_config[0].mode == "Active" && aws_lambda_function.processor.kms_key_arn == var.kms_key_arn && aws_cloudwatch_log_group.processor.retention_in_days == 365
    error_message = "The processor must be traced, encrypted with the platform key and keep a year of logs."
  }
}
run "small_account" {
  command = plan
  module { source = "../../modules/automation" }
  variables {
    name                 = "synthetic"
    lambda_zip           = "../../../build/lambda.zip"
    reserved_concurrency = -1
  }
  assert {
    condition     = aws_lambda_function.processor.reserved_concurrent_executions == -1
    error_message = "Accounts with a low concurrency limit must be able to reserve none."
  }
}
