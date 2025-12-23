# =========================
# Lambda - Errors High
# =========================
resource "aws_cloudwatch_metric_alarm" "lambda_errors_high" {
  alarm_name          = "lambda_errors_high"
  alarm_description   = "Lambda function errors elevated."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 1
  evaluation_periods  = 5
  datapoints_to_alarm = 2
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/Lambda"
  metric_name = "Errors"
  stat        = "Sum"
  period      = 60

  dimensions = {
    FunctionName = var.func_name
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Lambda - Duration p99 High
# =========================
resource "aws_cloudwatch_metric_alarm" "lambda_duration_p99_high" {
  alarm_name          = "lambda_duration_p99_high"
  alarm_description   = "Lambda duration p99 too high (tail latency)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 5000
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace           = "AWS/Lambda"
  metric_name         = "Duration"
  extended_statistic  = "p99"
  period              = 60

  dimensions = {
    FunctionName = var.func_name
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Lambda - Concurrency High
# =========================
resource "aws_cloudwatch_metric_alarm" "lambda_concurrency_high" {
  alarm_name          = "lambda_concurrency_high"
  alarm_description   = "Lambda concurrent executions high (throttle risk)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 50
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/Lambda"
  metric_name = "ConcurrentExecutions"
  stat        = "Maximum"
  period      = 60

  dimensions = {
    FunctionName = var.func_name
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Lambda - Invocations Zero (Poller Health)
# =========================
resource "aws_cloudwatch_metric_alarm" "lambda_invocations_zero" {
  alarm_name          = "lambda_invocations_zero"
  alarm_description   = "Lambda invocations dropped to zero (poller/scheduler may be down)."
  comparison_operator = "LessThanThreshold"
  threshold           = 1
  evaluation_periods  = 10
  datapoints_to_alarm = 10
  treat_missing_data  = "breaching"

  namespace   = "AWS/Lambda"
  metric_name = "Invocations"
  stat        = "Sum"
  period      = 60

  dimensions = {
    FunctionName = var.func_name
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}
