# Optimizaciones y Desempeño - Exercise 9.2

## Observability Automation

This repository contains the Terraform infrastructure for the FinAPI observability module. It provisions a complete, heartbeat-enabled observability stack and dashboard as code.

### Architecture

The `observability` module manages:
- **CloudWatch Log Group:** Retention policy for the application logs.
- **SNS Topics & Subscriptions:** Cross-region topics (`us-west-2` for standard alerts, `us-east-1` for billing) connected to an email endpoint.
- **CloudWatch Metric Alarms:**
  - `HTTP 5xx Count` (Threshold: >= 5 errors in 2 mins)
  - `Target Response Time` (Threshold: >= 1s avg in 2 mins)
  - `EstimatedCharges` (Billing alarm in `us-east-1`)
- **AWS Budget:** Monthly cost ceiling guardrail with 80% notification thresholds.
- **CloudWatch Dashboard:** Fully managed via `jsonencode()`, displaying live widgets for Request Count, HTTP 5xx Count, and Target Response Time.

### Setup and Deployment

1. **Configure Variables:**
   Update `envs/dev/dev.tfvars` with your team's real `alb_arn_suffix` and `notification_email`.

2. **Initialize and Apply:**
   ```bash
   terraform init
   terraform apply -var-file="envs/dev/dev.tfvars"
   ```
   *(Note: You will receive an AWS confirmation email for the SNS topics on your first apply. Be sure to click it to confirm).*

3. **View Dashboard:**
   Run the following command to get your direct dashboard link:
   ```bash
   terraform output dashboard_url
   ```

### Evidence
See the `evidence/dashboard.png` file for the dashboard in action after ingesting live HTTP traffic from a `curl` loop test.
