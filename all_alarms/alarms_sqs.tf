# =========================
# SQS - Visible Messages High
# =========================
resource "aws_cloudwatch_metric_alarm" "sqs_visible_messages_high" {
  alarm_name          = "sqs_visible_messages_high"
  alarm_description   = "SQS backlog (ApproximateNumberOfMessagesVisible) is high."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 100
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/SQS"
  metric_name = "ApproximateNumberOfMessagesVisible"
  stat        = "Average"
  period      = 60

  dimensions = {
    QueueName = var.queue_name
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# SQS - Oldest Message Age High
# =========================
resource "aws_cloudwatch_metric_alarm" "sqs_oldest_age_high" {
  alarm_name          = "sqs_oldest_age_high"
  alarm_description   = "SQS oldest message age is high (processing is behind)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 300
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/SQS"
  metric_name = "ApproximateAgeOfOldestMessage"
  stat        = "Maximum"
  period      = 60

  dimensions = {
    QueueName = var.queue_name
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}
