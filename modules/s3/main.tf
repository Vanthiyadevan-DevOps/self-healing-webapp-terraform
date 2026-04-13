# -----------------------------------------
# ALB Access Logs Bucket Creation
# -----------------------------------------
resource "aws_s3_bucket" "alb_access_log_buk" {
  bucket = "${var.project}-${var.environment}-${var.region}-${var.alb_access_log_bucket_name}"

  lifecycle {
    prevent_destroy = false # testing purpose false keep this as true
  }

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.alb_access_log_bucket_name}" })
}

# block all public access 
resource "aws_s3_bucket_public_access_block" "block_public_access" {
  bucket = aws_s3_bucket.alb_access_log_buk.id

  block_public_acls       = var.boolen
  block_public_policy     = var.boolen
  ignore_public_acls      = var.boolen
  restrict_public_buckets = var.boolen
}

# Ownership controls
resource "aws_s3_bucket_ownership_controls" "bucket_ownership" {
  bucket = aws_s3_bucket.alb_access_log_buk.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

# Bucket Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.alb_access_log_buk.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# bucket versioning
resource "aws_s3_bucket_versioning" "bucket_versioning" {
  bucket = aws_s3_bucket.alb_access_log_buk.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Lifecycle: Keep logs + auto expire
resource "aws_s3_bucket_lifecycle_configuration" "log_expire" {
  bucket = aws_s3_bucket.alb_access_log_buk.id

  rule {
    id     = "alb-logs-lifecycle"
    status = "Enabled"

    filter {
      prefix = "alb/self-healing-dev"
    }

    transition {
      days          = 30
      storage_class = "STANDARD_IA"
    }
    transition {
      days          = 90
      storage_class = "GLACIER"
    }
    expiration {
      days = 365
    }
    noncurrent_version_expiration {
      noncurrent_days = 90
    }
  }
}

# data source account id for use this one testing
data "aws_caller_identity" "current" {}


# --------------------------------------
# Bucket policy for ALB log delivery
# --------------------------------------
resource "aws_s3_bucket_policy" "alb_logs_bucket_policy" {
  bucket = aws_s3_bucket.alb_access_log_buk.id
  policy = jsonencode(
    {
      Version = "2012-10-17",
      Statement = [
        {
          # ---------------------------------------
          # Allow ALB Log Delivery to write logs
          # ---------------------------------------
          Sid    = "AllowALBLogDeliveryWrite"
          Effect = "Allow"
          Principal = {
            Service = "logdelivery.elasticloadbalancing.amazonaws.com"
          }
          Resource = "${aws_s3_bucket.alb_access_log_buk.arn}/alb/self-healing-dev/AWSLogs/${data.aws_caller_identity.current.account_id}/*"
          Action   = "s3:PutObject"
          Condition = {
            StringEquals = {
              "s3:x-amz-acl" = "bucket-owner-full-control"
            }
          }
        },
        # ---------------------------------------
        # Allow ALB to read bucket ACL
        # ---------------------------------------
        {
          Sid    = "AllowALBLogDeliveryAclCheck"
          Effect = "Allow"
          Principal = {
            Service = "logdelivery.elasticloadbalancing.amazonaws.com"
          }
          Action   = "s3:GetBucketAcl"
          Resource = aws_s3_bucket.alb_access_log_buk.arn
        }
        # ---------------------------------------
        # Deny non-HTTPS requests 
        # ---------------------------------------
      ]
    }
  )
}
# Require for final setup with acm and routef3 and https listener testing 
# ---------------------------------------
# Deny non-HTTPS requests 
# ---------------------------------------
# {
#           Sid = ""
#           Effect = "Deny"
#           Principal = "*"
#           Action = "s3:*"
#           Resource = [
#             aws_s3_bucket.alb_access_log_buk.arn,"${aws_s3_bucket.alb_access_log_buk.arn}/*"
#           ]
#           Condition = {
#             Bool = {
#               "aws:SecureTransport" = "false"
#             }
#           }
#         }

