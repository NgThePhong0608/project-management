variable "aws_region" {
  description = "AWS region for infrastructure deployment"
  type        = string
  default     = "ap-southeast-1"
}

variable "environment" {
  description = "Target environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "Application prefix for naming resources"
  type        = string
  default     = "pm"
}

variable "ecs_cluster_name" {
  description = "Name of the ECS cluster"
  type        = string
  default     = "pm-cluster"
}

variable "ecs_service_name" {
  description = "Name of the ECS service"
  type        = string
  default     = "pm-service"
}

variable "ecs_task_family" {
  description = "Family name of the ECS task definition"
  type        = string
  default     = "pm-task"
}

variable "log_group_name" {
  description = "Name of the CloudWatch log group"
  type        = string
  default     = "/pm-app/dev"
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table for chat messages"
  type        = string
  default     = "chat_messages"
}

variable "ssm_env_parameter_name" {
  description = "SSM Parameter Store path for application environment variables"
  type        = string
  default     = "/pm-app/dev/env"
}

variable "app_env_file" {
  description = "Local filename (relative to infra/) containing .env secrets to sync to SSM"
  type        = string
  default     = ".env.ssm"
}

variable "app_env_content" {
  description = "Optional raw .env content for SSM Parameter Store when running in CI without a local .env.ssm file"
  type        = string
  default     = ""
  sensitive   = true
}

variable "domain_name" {
  description = "Primary root domain managed in Route 53"
  type        = string
  default     = "ngthephong01.io.vn"
}

variable "sns_display_name" {
  description = "Display name for the SNS notification topic"
  type        = string
  default     = "PM-Dev-SNS"
}

variable "rds_identifier" {
  description = "RDS MySQL DB instance identifier"
  type        = string
  default     = "pm-database"
}

variable "rds_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "rds_db_name" {
  description = "Initial database name inside RDS"
  type        = string
  default     = "project_management"
}

variable "rds_master_username" {
  description = "Master username for RDS MySQL"
  type        = string
  default     = "admin"
}

variable "ec2_instance_type" {
  description = "EC2 instance type for the ECS container node"
  type        = string
  default     = "t3.micro"
}

variable "ec2_key_name" {
  description = "EC2 SSH key pair name"
  type        = string
  default     = "pm-key"
}

variable "ec2_ami_id" {
  description = "AMI ID for the ECS container node"
  type        = string
  default     = "ami-07e095c7966985339"
}

variable "vpc_id" {
  description = "Target VPC ID"
  type        = string
  default     = "vpc-05d7f7c1821ab2b1c"
}

variable "ec2_subnet_id" {
  description = "Subnet ID for the ECS EC2 node"
  type        = string
  default     = "subnet-04925136750e553e4"
}

variable "ec2_sg_id" {
  description = "Security group ID for the ECS EC2 node"
  type        = string
  default     = "sg-03fb5996824c77e27"
}

variable "rds_sg_id" {
  description = "Security group ID for RDS MySQL"
  type        = string
  default     = "sg-088108b2ec8db6fcd"
}

variable "ecs_node_instance_id" {
  description = "Existing EC2 instance ID for pm-ecs-node"
  type        = string
  default     = "i-0a8205a537bb99bef"
}

variable "ecs_node_eip_allocation_id" {
  description = "Existing Elastic IP allocation ID attached to pm-ecs-node"
  type        = string
  default     = "eipalloc-0d09b82494e1031d5"
}

variable "route53_zone_id" {
  description = "Existing Route 53 Hosted Zone ID"
  type        = string
  default     = "Z10170971U2U0K64CXH74"
}

variable "cloudfront_distribution_id" {
  description = "Existing CloudFront distribution ID"
  type        = string
  default     = "E390MVPNUAPITE"
}

variable "cloudfront_acm_cert_uuid" {
  description = "ACM certificate UUID in us-east-1 used by CloudFront"
  type        = string
  default     = "3c04856d-8d2c-40f0-acc1-359421082ff5"
}
