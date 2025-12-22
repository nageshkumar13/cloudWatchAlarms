resource "aws_cloudwatch_metric_alarm" "api_latency_p99" {
  alarm_name          = "api-latency-p99-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  threshold           = 2
  period              = 60
  namespace           = "AWS/ApplicationELB"
  metric_name         = "TargetResponseTime"
  extended_statistic  = "p99"

  dimensions = {
    TargetGroup = var.target_group
  }

  alarm_description = "API p99 latency exceeds 2 seconds"
  alarm_actions     = [aws_sns_topic.alerts.arn]
}
