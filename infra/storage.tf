# ==============================================================================
# Amazon S3 (Application Storage)
# ==============================================================================

resource "aws_s3_bucket" "app_storage" {
  bucket = "${var.app_name}-s3-storage-${data.aws_caller_identity.current.account_id}-${var.aws_region}-an"

  lifecycle {
    # Guard uploaded user assets and attachments against accidental deletion
    prevent_destroy = true
  }
}

