locals {
  alarm_actions = [var.alarm_topic_arn]
  ok_actions    = [var.alarm_topic_arn]

  # Common defaults
  default_period              = 60
  default_evaluation_periods  = 5
  default_datapoints_to_alarm = 3
}
