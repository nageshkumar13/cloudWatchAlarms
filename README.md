# cloudWatchAlarms
A repo for terraform codes of creating cloudwatch aalarms
### Deploy alarms
```bash
terraform init
terraform plan  \
  -var="alarm_topic_arn=arn:aws:sns:us-east-1:123456789012:your-topic" \
  -var="ecs_lb=app/your-alb/abc123" \
  -var="ecs_cluster=your-cluster" \
  -var="queue_name=your-queue-name" \
  -var="func_name=your-lambda-name" \
  -var="redis_cluster_id=your-redis" \
  -var="redis_cluster_id_001=your-redis-001" \
  -var="redis_cluster_id_002=your-redis-002" \
  -var="db_id=your-rds-id"

terraform apply
