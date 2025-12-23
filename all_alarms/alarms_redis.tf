# =========================
# Redis - Evictions High
# =========================
resource "aws_cloudwatch_metric_alarm" "redis_evictions_high" {
  alarm_name          = "redis_evictions_high"
  alarm_description   = "Redis evictions detected (memory pressure)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 0
  evaluation_periods  = 5
  datapoints_to_alarm = 1
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ElastiCache"
  metric_name = "Evictions"
  stat        = "Sum"
  period      = 60

  dimensions = {
    CacheClusterId = var.redis_cluster_id_001
    CacheNodeId    = var.redis_cache_node_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Redis - Memory Usage % High
# =========================
resource "aws_cloudwatch_metric_alarm" "redis_memory_pct_high" {
  alarm_name          = "redis_memory_pct_high"
  alarm_description   = "Redis DatabaseMemoryUsagePercentage is high."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ElastiCache"
  metric_name = "DatabaseMemoryUsagePercentage"
  stat        = "Average"
  period      = 60

  dimensions = {
    CacheClusterId = var.redis_cluster_id_001
    CacheNodeId    = var.redis_cache_node_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Redis - Swap Usage High
# =========================
resource "aws_cloudwatch_metric_alarm" "redis_swap_usage_high" {
  alarm_name          = "redis_swap_usage_high"
  alarm_description   = "Redis SwapUsage is elevated (severe memory stress)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 0
  evaluation_periods  = 5
  datapoints_to_alarm = 1
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ElastiCache"
  metric_name = "SwapUsage"
  stat        = "Average"
  period      = 60

  dimensions = {
    CacheClusterId = var.redis_cluster_id_001
    CacheNodeId    = var.redis_cache_node_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Redis - CPU High
# =========================
resource "aws_cloudwatch_metric_alarm" "redis_cpu_high" {
  alarm_name          = "redis_cpu_high"
  alarm_description   = "Redis CPUUtilization is high."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ElastiCache"
  metric_name = "CPUUtilization"
  stat        = "Average"
  period      = 60

  dimensions = {
    CacheClusterId = var.redis_cluster_id_001
    CacheNodeId    = var.redis_cache_node_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Redis - Engine CPU High
# =========================
resource "aws_cloudwatch_metric_alarm" "redis_engine_cpu_high" {
  alarm_name          = "redis_engine_cpu_high"
  alarm_description   = "Redis EngineCPUUtilization is high."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 80
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ElastiCache"
  metric_name = "EngineCPUUtilization"
  stat        = "Average"
  period      = 60

  dimensions = {
    CacheClusterId = var.redis_cluster_id_001
    CacheNodeId    = var.redis_cache_node_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}

# =========================
# Redis - Connections High
# =========================
resource "aws_cloudwatch_metric_alarm" "redis_connections_high" {
  alarm_name          = "redis_connections_high"
  alarm_description   = "Redis current connections high (possible leak or surge)."
  comparison_operator = "GreaterThanThreshold"
  threshold           = 2000
  evaluation_periods  = 5
  datapoints_to_alarm = 3
  treat_missing_data  = "notBreaching"

  namespace   = "AWS/ElastiCache"
  metric_name = "CurrConnections"
  stat        = "Maximum"
  period      = 60

  dimensions = {
    CacheClusterId = var.redis_cluster_id
    CacheNodeId    = var.redis_cache_node_id
  }

  alarm_actions = local.alarm_actions
  ok_actions    = local.ok_actions
}
