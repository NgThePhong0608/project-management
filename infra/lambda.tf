# ==============================================================================
# AWS Lambda Functions
# ==============================================================================

resource "aws_lambda_function" "image_optimizer" {
  function_name = "${var.app_name}-image-optimizer-${var.environment}"
  role          = aws_iam_role.lambda_execution.arn
  handler       = "index.handler"
  runtime       = "nodejs22.x"
  timeout       = 30
  memory_size   = 1024
  architectures = ["x86_64"]

  # Placeholder package path; actual Lambda artifacts are built and deployed via lambda/scripts/
  filename = "${path.module}/../lambda/dist/image-optimizer.zip"

  lifecycle {
    ignore_changes = [filename, source_code_hash, environment]
  }
}

