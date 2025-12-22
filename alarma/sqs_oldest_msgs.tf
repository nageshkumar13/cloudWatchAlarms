resource "aws_cloudwatch_metric_alarm" "sqs_oldest_age" {
  alarm_name          = "sqs-oldest-message-age-high"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  threshold           = 300
  period              = 60
  statistic           = "Average"
  namespace           = "AWS/SQS"
  metric_name         = "ApproximateAgeOfOldestMessage"

  dimensions = {
    QueueName = var.sqs_queue_name
  }

  alarm_actions = [aws_sns_topic.alerts.arn]
}
