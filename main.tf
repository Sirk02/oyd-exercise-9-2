module "observability" {
  source = "./modules/observability"

  aws_region                  = var.aws_region
  log_retention_days          = 30
  notification_email          = var.notification_email
  alb_arn_suffix              = var.alb_arn_suffix
  estimated_charges_threshold = var.estimated_charges_threshold
  monthly_budget_usd          = var.monthly_budget_usd

  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }
}
