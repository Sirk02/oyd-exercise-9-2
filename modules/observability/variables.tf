variable "log_retention_days" {
  type    = number
  default = 30
}

variable "notification_email" {
  type = string
}

variable "alb_arn_suffix" {
  type = string
}

variable "estimated_charges_threshold" {
  type = number
}

variable "monthly_budget_usd" {
  type = number
}

variable "aws_region" {
  type = string
}
