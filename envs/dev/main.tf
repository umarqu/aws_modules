module "data" {
  source = "../../modules/s3-kms"
  name   = "practice-dev-data"
}

output "bucket_name" {
  value = module.data.bucket_name
}

output "kms_key_arn" {
  value = module.data.kms_key_arn
}
