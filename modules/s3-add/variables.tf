variable "bucket_name" {
  description = "Globally unique name of the S3 bucket."
  type        = string
}

variable "force_destroy" {
  description = "Allow the bucket to be destroyed even if it contains objects."
  type        = bool
  default     = false
}

variable "enable_versioning" {
  description = "Enable object versioning."
  type        = bool
  default     = true
}

variable "kms_key_arn" {
  description = "ARN of a KMS key for SSE-KMS. If null, the AWS-managed key (SSE-S3) is used."
  type        = string
  default     = null
}

variable "bucket_key_enabled" {
  description = "Use S3 Bucket Keys to reduce KMS request costs (only applies with SSE-KMS)."
  type        = bool
  default     = true
}

variable "lifecycle_rules" {
  description = "Optional lifecycle rules."
  type = list(object({
    id                         = string
    enabled                    = bool
    prefix                     = optional(string, "")
    expiration_days            = optional(number)
    noncurrent_expiration_days = optional(number)
    transition_days           = optional(number)
    transition_storage_class   = optional(string, "STANDARD_IA")
  }))
  default = []
}

variable "tags" {
  description = "Tags to apply to the bucket."
  type        = map(string)
  default     = {}
}