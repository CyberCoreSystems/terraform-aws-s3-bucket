# Hardened-by-default private S3 bucket: encryption, versioning, public-access
# block, and TLS-only access policy. Works with Terraform and OpenTofu.

resource "aws_s3_bucket" "this" {
  # checkov:skip=CKV_AWS_18: access logging is an explicit buyer knob via access_log_bucket (default null — it needs a buyer-owned log-destination bucket a sold module cannot assume exists); aws_s3_bucket_logging.this wires it when set
  # checkov:skip=CKV_AWS_144: cross-region replication needs a buyer-owned destination bucket in another region plus a replication IAM role — infrastructure outside a single-bucket module's scope; versioning, its prerequisite, defaults to enabled
  # checkov:skip=CKV2_AWS_62: event notifications target buyer-owned SQS/SNS/Lambda consumers, and aws_s3_bucket_notification is exclusive per bucket — buyers attach it externally against the bucket_id output
  bucket        = var.bucket_name
  force_destroy = var.force_destroy
  tags          = var.tags
}

# Server access logging into a buyer-owned destination bucket (opt-in).
resource "aws_s3_bucket_logging" "this" {
  count = var.access_log_bucket == null ? 0 : 1

  bucket        = aws_s3_bucket.this.id
  target_bucket = var.access_log_bucket
  target_prefix = var.access_log_prefix
}

# Default lifecycle hygiene: abort incomplete multipart uploads so failed
# uploads never accumulate storage cost. Set the variable to null to disable
# and manage the bucket's lifecycle configuration outside the module.
resource "aws_s3_bucket_lifecycle_configuration" "this" {
  count = var.abort_incomplete_multipart_upload_days == null ? 0 : 1

  bucket = aws_s3_bucket.this.id

  rule {
    id     = "abort-incomplete-multipart-uploads"
    status = "Enabled"

    filter {}

    abort_incomplete_multipart_upload {
      days_after_initiation = var.abort_incomplete_multipart_upload_days
    }
  }
}

resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.this.id
  versioning_configuration {
    status = var.versioning_enabled ? "Enabled" : "Suspended"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.this.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.kms_key_arn == null ? "AES256" : "aws:kms"
      kms_master_key_id = var.kms_key_arn
    }
    bucket_key_enabled = var.kms_key_arn != null
  }
}

resource "aws_s3_bucket_public_access_block" "this" {
  bucket                  = aws_s3_bucket.this.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Deny any non-TLS access.
data "aws_iam_policy_document" "tls_only" {
  statement {
    sid       = "DenyInsecureTransport"
    effect    = "Deny"
    actions   = ["s3:*"]
    resources = [aws_s3_bucket.this.arn, "${aws_s3_bucket.this.arn}/*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    condition {
      test     = "Bool"
      variable = "aws:SecureTransport"
      values   = ["false"]
    }
  }
}

resource "aws_s3_bucket_policy" "tls_only" {
  bucket = aws_s3_bucket.this.id
  policy = data.aws_iam_policy_document.tls_only.json
}
