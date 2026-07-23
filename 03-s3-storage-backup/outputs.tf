output "bucket_name" {
  description = "Nome do bucket S3 criado para o CloudOps Lab"
  value       = aws_s3_bucket.storage.bucket
}

output "bucket_arn" {
  description = "ARN do bucket S3"
  value       = aws_s3_bucket.storage.arn
}

output "s3_uri" {
  description = "URI S3 do bucket"
  value       = "s3://${aws_s3_bucket.storage.bucket}"
}

output "ec2_role_name" {
  description = "Role que recebeu a policy de acesso ao S3"
  value       = data.aws_iam_role.ec2_role.name
}