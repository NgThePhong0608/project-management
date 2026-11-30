# ==============================================================================
# Config-driven Import Blocks (Terraform >= 1.7.0)
# ==============================================================================
# Import IDs are derived from variables and dynamic caller identity data sources
# to prevent mismatched imports across environments.
# ==============================================================================

# --- ECR Repositories ---
import {
  to = aws_ecr_repository.app
  id = "${var.app_name}-app"
}

import {
  to = aws_ecr_repository.nginx
  id = "${var.app_name}-nginx"
}

# --- ECS Cluster & Service ---
import {
  to = aws_ecs_cluster.main
  id = var.ecs_cluster_name
}

import {
  to = aws_ecs_service.main
  id = "${var.ecs_cluster_name}/${var.ecs_service_name}"
}

# --- CloudWatch Log Group ---
import {
  to = aws_cloudwatch_log_group.app_logs
  id = var.log_group_name
}

# --- DynamoDB Table ---
import {
  to = aws_dynamodb_table.chat_messages
  id = var.dynamodb_table_name
}

# --- SSM Parameter Store ---
import {
  to = aws_ssm_parameter.app_env
  id = var.ssm_env_parameter_name
}

# --- SQS & SNS ---
import {
  to = aws_sqs_queue.main
  id = "https://sqs.${var.aws_region}.amazonaws.com/${data.aws_caller_identity.current.account_id}/${var.app_name}-queue-${var.environment}"
}

import {
  to = aws_sns_topic.notifications
  id = "arn:aws:sns:${var.aws_region}:${data.aws_caller_identity.current.account_id}:${var.app_name}-notifications-${var.environment}"
}

# --- S3 Storage ---
import {
  to = aws_s3_bucket.app_storage
  id = "${var.app_name}-s3-storage-${data.aws_caller_identity.current.account_id}-${var.aws_region}-an"
}

# --- RDS MySQL ---
import {
  to = aws_db_instance.main
  id = var.rds_identifier
}

# --- Security Groups, EC2 & Elastic IP ---
import {
  to = aws_security_group.ec2
  id = var.ec2_sg_id
}

import {
  to = aws_security_group.rds
  id = var.rds_sg_id
}

import {
  to = aws_instance.ecs_node
  id = var.ecs_node_instance_id
}

import {
  to = aws_eip.ecs_node
  id = var.ecs_node_eip_allocation_id
}

# --- Route 53, ACM (us-east-1) & CloudFront ---
import {
  to = aws_route53_zone.main
  id = var.route53_zone_id
}

import {
  to = aws_acm_certificate.cloudfront
  id = "arn:aws:acm:us-east-1:${data.aws_caller_identity.current.account_id}:certificate/${var.cloudfront_acm_cert_uuid}"
}

import {
  to = aws_cloudfront_distribution.main
  id = var.cloudfront_distribution_id
}

import {
  to = aws_route53_record.pm_alias
  id = "${var.route53_zone_id}_pm.${var.domain_name}_A"
}

# --- IAM Roles & Lambda ---
import {
  to = aws_iam_role.ecs_instance
  id = "ecsInstanceRole"
}

import {
  to = aws_iam_role.ecs_task_execution
  id = "ecsTaskExecutionRole"
}

import {
  to = aws_iam_role.lambda_execution
  id = "${var.app_name}-lambda-execution-role"
}

import {
  to = aws_lambda_function.image_optimizer
  id = "${var.app_name}-image-optimizer-${var.environment}"
}
