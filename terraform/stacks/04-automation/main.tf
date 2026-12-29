module "platform" {
  source               = "../../modules/automation"
  name                 = local.name
  account_id           = var.account_id
  region               = var.region
  tags                 = local.tags
  kms_key_arn          = var.kms_key_arn
  table_name           = var.table_name
  table_arn            = var.table_arn
  lambda_zip           = var.lambda_zip
  allowed_accounts     = var.allowed_accounts
  reserved_concurrency = var.reserved_concurrency
  log_retention_days   = var.log_retention_days
  alert_topic_arn      = var.alert_topic_arn
}
output "event_bus_arn" { value = module.platform.event_bus_arn }
