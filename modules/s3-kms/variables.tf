variable "name" {
  description = "Prefix for the bucket and KMS alias."
  type        = string
}

variable "tags" {
  description = "Tags applied to all resources."
  type        = map(string)
  default     = {}
}
