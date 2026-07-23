output "instance_id" {
  description = "ID da EC2 criada via Terraform"
  value       = aws_instance.terraform_ec2.id
}

output "public_ip" {
  description = "IP publico da EC2 criada via Terraform"
  value       = aws_instance.terraform_ec2.public_ip
}

output "public_url" {
  description = "URL publica para acessar o Nginx"
  value       = "http://${aws_instance.terraform_ec2.public_ip}"
}