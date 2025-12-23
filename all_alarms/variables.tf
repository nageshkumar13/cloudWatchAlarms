variable "aws_region" {
  type    = string
  default = "us-east-1"
}

# SNS topic ARN for notifications (PagerDuty/Lambda/SNS->Email/Slack, etc.)
variable "alarm_topic_arn" {
  type        = string
  description = "SNS topic ARN for CloudWatch alarm_actions and ok_actions"
}

# --- Dashboard parameters used in alarms ---
variable "ecs_lb" {
  type        = string
  description = "ALB LoadBalancer dimension value (e.g., app/my-alb/123abc...)"
}

variable "ecs_cluster" {
  type        = string
  description = "ECS cluster name"
}

variable "queue_name" {
  type        = string
  description = "SQS queue name (not URL)"
}

variable "func_name" {
  type        = string
  description = "Lambda function name"
}

# ECS service names from your widgets
variable "ecs_backend_service_name" {
  type        = string
  default     = "backend-api"
  description = "ECS backend service name"
}

variable "ecs_frontend_service_name" {
  type        = string
  default     = "frontend"
  description = "ECS frontend service name"
}

# Redis (ElastiCache) cluster IDs used by your widgets
variable "redis_cluster_id" {
  type        = string
  description = "ElastiCache cache cluster base id (without -001/-002 suffix if you use them separately)"
}

# If you have node-specific IDs in use (-001/-002), keep both
variable "redis_cluster_id_001" {
  type        = string
  description = "ElastiCache CacheClusterId for node 1 (e.g., myredis-001)"
}

variable "redis_cluster_id_002" {
  type        = string
  description = "ElastiCache CacheClusterId for node 2 (e.g., myredis-002)"
}

variable "redis_cache_node_id" {
  type        = string
  default     = "0001"
  description = "ElastiCache CacheNodeId"
}

variable "db_id" {
  type        = string
  description = "RDS DBInstanceIdentifier"
}

# --- Optional: log groups used in the Logs Insights widget ---
# Provide the exact log group names if you want metric filters + alarms.
variable "log_group_ecs_frontend" {
  type        = string
  default     = ""
  description = "CloudWatch log group for ECS frontend (e.g., /ecs/prod/regain/frontend). Leave empty to skip log alarms."
}

variable "log_group_ecs_backend" {
  type        = string
  default     = ""
  description = "CloudWatch log group for ECS backend (e.g., /ecs/prod/regain/backend-api). Leave empty to skip log alarms."
}

variable "log_group_lambda" {
  type        = string
  default     = ""
  description = "CloudWatch log group for Lambda (e.g., /aws/lambda/prod-regain-processor). Leave empty to skip log alarms."
}

variable "log_group_batch" {
  type        = string
  default     = ""
  description = "CloudWatch log group for batch jobs (e.g., /aws/batch/job/regain/prod/gpu-worker). Leave empty to skip log alarms."
}
