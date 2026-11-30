# ==============================================================================
# Amazon SQS & Amazon SNS
# ==============================================================================

resource "aws_sqs_queue" "main" {
  name                       = "${var.app_name}-queue-${var.environment}"
  delay_seconds              = 0
  message_retention_seconds  = 345600
  receive_wait_time_seconds  = 20
  visibility_timeout_seconds = 90
  sqs_managed_sse_enabled    = true

  lifecycle {
    # AWS increased SQS max_message_size to 1 MiB, which exceeds AWS provider v5 schema validation (256 KiB)
    ignore_changes = [max_message_size]
  }
}

resource "aws_sns_topic" "notifications" {
  name         = "${var.app_name}-notifications-${var.environment}"
  display_name = var.sns_display_name
}
