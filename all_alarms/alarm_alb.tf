# =========================
# ALB - RequestCount Low
# =========================
resource "aws_cloudwatch_metric_alarm" "alb_request_count_low" {
  alarm_name          = "alb_request_count_low"
  alarm_description   = "ALB traffic dropped (possible outage or routing issue)."
  comparison_operator = "LessThanThreshold"
  threshold           = 1
  evaluation_periods  = 5
  datapoints_to_alarm = 5
  treat_missing_data  = "breaching"

  namespace   = "AWS/ApplicationELB"
  metric_name = "RequestCount"
  stat        = "Sum"
  period      = 60

  dimensions = {
    LoadBalancer = var.ecs_lb
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# ALB - Availability % Low (Metric Math)
# =========================
resource "aws_cloudwatch_metric_alarm" "alb_availability_low" {
  alarm_name          = "alb_availability_low"
  alarm_description   = "Computed availability fell below threshold (derived from 5XX / RequestCount)."
  comparison_operator = "LessThanThreshold"
  threshold           = 99.9
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "breaching"

  metric_query {
    id          = "m5xx"
    return_data = false

    metric {
      namespace   = "AWS/ApplicationELB"
      metric_name = "HTTPCode_ELB_5XX_Count"
      stat        = "Sum"
      period      = 60
      dimensions = {
        LoadBalancer = var.ecs_lb
      }
    }
  }

  metric_query {
    id          = "mreq"
    return_data = false

    metric {
      namespace   = "AWS/ApplicationELB"
      metric_name = "RequestCount"
      stat        = "Sum"
      period      = 60
      dimensions = {
        LoadBalancer = var.ecs_lb
      }
    }
  }

  metric_query {
    id          = "avail"
    label       = "Availability %"
    return_data = true

    # Similar to your dashboard math: 100 * (1 - FILL(5xx,0) / FILL(req,1))
    expression = "100 * (1 - (FILL(m5xx,0) / FILL(mreq,1)))"
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# ALB - 5XX High
# =========================
resource "aws_cloudwatch_metric_alarm" "alb_5xx_high" {
  alarm_name          = "alb_5xx_high"
  alarm_description   = "ALB 5XX errors elevated."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 5
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ApplicationELB"
  metric_name = "HTTPCode_ELB_5XX_Count"
  stat        = "Sum"
  period      = 60

  dimensions = {
    LoadBalancer = var.ecs_lb
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# ALB - TargetResponseTime p99 High
# =========================
resource "aws_cloudwatch_metric_alarm" "alb_target_response_time_p99_high" {
  alarm_name          = "alb_target_response_time_p99_high"
  alarm_description   = "ALB TargetResponseTime p99 too high (tail latency)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 2.0
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ApplicationELB"
  metric_name = "TargetResponseTime"
  extended_statistic = "p99"
  period      = 60

  dimensions = {
    LoadBalancer = var.ecs_lb
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}
