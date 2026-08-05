variable "bucket_name" {
  description = "Globally-unique S3 bucket name."
  type        = string
}

variable "versioning_enabled" {
  description = "Enable object versioning."
  type        = bool
  default     = true
}

variable "kms_key_arn" {
  description = "KMS key ARN for SSE-KMS. If null, the AWS-managed aws/s3 key is used."
  type        = string
  default     = null
}

variable "access_log_bucket" {
  description = "Name of a buyer-owned S3 bucket that receives server access logs for this bucket. Null disables access logging."
  type        = string
  default     = null
}

variable "access_log_prefix" {
  description = "Key prefix for server access log objects (used only when access_log_bucket is set)."
  type        = string
  default     = "s3-access-logs/"
}

variable "abort_incomplete_multipart_upload_days" {
  description = "Days after initiation before incomplete multipart uploads are aborted by the default lifecycle rule. Set to null to disable the rule and manage aws_s3_bucket_lifecycle_configuration outside the module."
  type        = number
  default     = 7

  validation {
    condition     = var.abort_incomplete_multipart_upload_days == null ? true : var.abort_incomplete_multipart_upload_days >= 1
    error_message = "abort_incomplete_multipart_upload_days must be null or at least 1."
  }
}

variable "force_destroy" {
  description = "Allow Terraform to destroy a non-empty bucket."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
