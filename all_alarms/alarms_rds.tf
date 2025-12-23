# =========================
# RDS - CPU High
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_cpu_high" {
  alarm_name          = "rds_cpu_high"
  alarm_description   = "RDS CPUUtilization is high."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "CPUUtilization"
  stat        = "Average"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# RDS - Free Storage Low (Bytes)
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_free_storage_low" {
  alarm_name          = "rds_free_storage_low"
  alarm_description   = "RDS FreeStorageSpace is low."
  comparison_operator = "LessThanThreshold"
  # 20 GiB in bytes
  threshold           = 20 * 1024 * 1024 * 1024
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "FreeStorageSpace"
  stat        = "Average"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# RDS - Freeable Memory Low (Bytes)
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_freeable_memory_low" {
  alarm_name          = "rds_freeable_memory_low"
  alarm_description   = "RDS FreeableMemory is low."
  comparison_operator = "LessThanThreshold"
  # 1 GiB in bytes
  threshold           = 1 * 1024 * 1024 * 1024
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "FreeableMemory"
  stat        = "Average"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# RDS - Disk Queue Depth High
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_disk_queue_depth_high" {
  alarm_name          = "rds_disk_queue_depth_high"
  alarm_description   = "RDS DiskQueueDepth elevated (IO contention)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 20
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "DiskQueueDepth"
  stat        = "Average"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# RDS - Read Latency High (Seconds)
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_read_latency_high" {
  alarm_name          = "rds_read_latency_high"
  alarm_description   = "RDS ReadLatency elevated."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 0.05
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "ReadLatency"
  stat        = "Average"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# RDS - Write Latency High (Seconds)
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_write_latency_high" {
  alarm_name          = "rds_write_latency_high"
  alarm_description   = "RDS WriteLatency elevated."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 0.05
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "WriteLatency"
  stat        = "Average"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# RDS - Connections High
# =========================
resource "aws_cloudwatch_metric_alarm" "rds_connections_high" {
  alarm_name          = "rds_connections_high"
  alarm_description   = "RDS DatabaseConnections high (pool pressure)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 500
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/RDS"
  metric_name = "DatabaseConnections"
  stat        = "Maximum"
  period      = 60

  dimensions = {
    DBInstanceIdentifier = var.db_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}
