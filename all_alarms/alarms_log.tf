locals {
  enable_log_alarms = (
    length(var.log_group_ecs_frontend) > 0 ||
    length(var.log_group_ecs_backend)  > 0 ||
    length(var.log_group_lambda)       > 0 ||
    length(var.log_group_batch)        > 0
  )

  app_error_namespace = "Chimera/AppErrors"
  app_error_metric    = "ErrorCount"
}

# Helper: define metric filters only for non-empty log groups
resource "aws_cloudwatch_log_metric_filter" "errors_ecs_frontend" {
  count          = length(var.log_group_ecs_frontend) > 0 ? 1 : 0
  name           = "errors_ecs_frontend"
  log_group_name = var.log_group_ecs_frontend

  # Matches terms similar to your Logs Insights query intent
  pattern = "?ERROR ?Error ?exception ?Exception ?fail ?Fail"

  metric_transformation {
    name      = local.app_error_metric
    namespace = local.app_error_namespace
    value     = "1"
  }
}

resource "aws_cloudwatch_log_metric_filter" "errors_ecs_backend" {
  count          = length(var.log_group_ecs_backend) > 0 ? 1 : 0
  name           = "errors_ecs_backend"
  log_group_name = var.log_group_ecs_backend

  pattern = "?ERROR ?Error ?exception ?Exception ?fail ?Fail"

  metric_transformation {
    name      = local.app_error_metric
    namespace = local.app_error_namespace
    value     = "1"
  }
}

resource "aws_cloudwatch_log_metric_filter" "errors_lambda" {
  count          = length(var.log_group_lambda) > 0 ? 1 : 0
  name           = "errors_lambda"
  log_group_name = var.log_group_lambda

  pattern = "?ERROR ?Error ?exception ?Exception ?fail ?Fail"

  metric_transformation {
    name      = local.app_error_metric
    namespace = local.app_error_namespace
    value     = "1"
  }
}

resource "aws_cloudwatch_log_metric_filter" "errors_batch" {
  count          = length(var.log_group_batch) > 0 ? 1 : 0
  name           = "errors_batch"
  log_group_name = var.log_group_batch

  pattern = "?ERROR ?Error ?exception ?Exception ?fail ?Fail"

  metric_transformation {
    name      = local.app_error_metric
    namespace = local.app_error_namespace
    value     = "1"
  }
}

# =========================
# App Logs - Error Count High (derived from metric filters)
# =========================
resource "aws_cloudwatch_metric_alarm" "app_error_count_high" {
  count = local.enable_log_alarms ? 1 : 0

  alarm_name          = "app_error_count_high"
  alarm_description   = "Application error keywords spiking across monitored log groups."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 10
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = local.app_error_namespace
  metric_name = local.app_error_metric
  stat        = "Sum"
  period      = 60

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}
