variable "name" {
  type    = string
  default = "cloud-security"
}

variable "account_id" {
  type = string
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "environment" {
  type    = string
  default = "development"
}

variable "kms_key_arn" {
  type = string
}

variable "table_name" {
  type = string
}

variable "table_arn" {
  type = string
}

variable "lambda_zip" {
  type    = string
  default = "../../../build/lambda.zip"
}

variable "allowed_accounts" {
  type = list(string)
}

variable "alert_topic_arn" {
  type    = string
  default = null
}

variable "reserved_concurrency" {
  type        = number
  default     = 5
  description = "Lambda concurrency reserved for this function. Use -1 to reserve none, for example in accounts whose concurrency limit is 10."
  validation {
    condition     = var.reserved_concurrency == -1 || var.reserved_concurrency >= 1
    error_message = "Use -1 to reserve none, or a value of 1 or more. Zero would stop the function."
  }
}

variable "log_retention_days" {
  type        = number
  default     = 365
  description = "Days to keep function and API logs."
  validation {
    condition     = contains([30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1096, 1827, 2192, 2557, 2922, 3288, 3653], var.log_retention_days)
    error_message = "Use a period supported by CloudWatch Logs, from 30 days."
  }
}
