output "alb_access_log_bucket_name" {
  value = aws_s3_bucket.alb_access_log_buk.bucket
}

output "bucket_policy_id" {
  value = aws_s3_bucket_policy.alb_logs_bucket_policy.id
}