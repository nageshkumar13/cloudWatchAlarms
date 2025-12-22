resource "aws_cloudwatch_metric_alarm" "api_availability" {
  alarm_name          = "api-availability-low"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  threshold           = 1
  period              = 60
  statistic           = "Sum"
  namespace           = "AWS/ApplicationELB"
  metric_name         = "HTTPCode_Target_5XX_Count"

  dimensions = {
    LoadBalancer = var.alb_arn
  }

  alarm_description = "API availability degraded (5XX detected)"
  alarm_actions     = [aws_sns_topic.alerts.arn]
}
