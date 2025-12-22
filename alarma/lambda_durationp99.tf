resource "aws_cloudwatch_metric_alarm" "lambda_duration_p99" {
  alarm_name          = "lambda-duration-p99-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  threshold           = 3000
  period              = 60
  namespace           = "AWS/Lambda"
  metric_name         = "Duration"
  extended_statistic  = "p99"

  dimensions = {
    FunctionName = var.lambda_function_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}
