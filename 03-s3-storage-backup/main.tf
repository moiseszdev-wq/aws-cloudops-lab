data "aws_caller_identity" "current" {}

data "aws_iam_role" "ec2_role" {
  name = var.ec2_role_name
}

locals {
  bucket_name = "${var.project_name}-${var.environment}-${data.aws_caller_identity.current.account_id}-storage"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "terraform"
    Owner       = "moises"
    Module      = "s3-storage-backup"
  }
}

resource "aws_s3_bucket" "storage" {
  bucket        = local.bucket_name
  force_destroy = true

  tags = merge(local.common_tags, {
    Name = local.bucket_name
  })
}

resource "aws_s3_bucket_public_access_block" "storage" {
  bucket = aws_s3_bucket.storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "storage" {
  bucket = aws_s3_bucket.storage.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}

resource "aws_s3_bucket_versioning" "storage" {
  bucket = aws_s3_bucket.storage.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "storage" {
  bucket = aws_s3_bucket.storage.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

data "aws_iam_policy_document" "ec2_s3_access" {
  statement {
    sid = "AllowListBucket"

    actions = [
      "s3:ListBucket"
    ]

    resources = [
      aws_s3_bucket.storage.arn
    ]
  }

  statement {
    sid = "AllowObjectActions"

    actions = [
      "s3:GetObject",
      "s3:PutObject",
      "s3:DeleteObject"
    ]

    resources = [
      "${aws_s3_bucket.storage.arn}/*"
    ]
  }
}

resource "aws_iam_policy" "ec2_s3_access" {
  name        = "${var.project_name}-${var.environment}-ec2-s3-access"
  description = "Permite que a EC2 do CloudOps Lab acesse o bucket S3 privado do projeto"
  policy      = data.aws_iam_policy_document.ec2_s3_access.json

  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "ec2_s3_access" {
  role       = data.aws_iam_role.ec2_role.name
  policy_arn = aws_iam_policy.ec2_s3_access.arn
}