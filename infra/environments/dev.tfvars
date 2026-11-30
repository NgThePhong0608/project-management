# Development environment configuration
aws_region          = "ap-southeast-1"
environment         = "dev"
app_name            = "pm"
ecs_cluster_name    = "pm-cluster"
ecs_service_name    = "pm-service"
ecs_task_family     = "pm-task"
log_group_name      = "/pm-app/dev"
dynamodb_table_name = "chat_messages"
rds_identifier      = "pm-database"
rds_instance_class  = "db.t3.micro"
ec2_instance_type   = "t3.micro"
sns_display_name    = "PM-Dev-SNS"

