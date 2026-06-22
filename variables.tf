variable "aws_region" {
  type    = string
  default = "us-west-2"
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
