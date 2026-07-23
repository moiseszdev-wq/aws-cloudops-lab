variable "aws_region" {
  description = "Região AWS onde os recursos serão criados"
  type        = string
  default     = "us-east-2"
}

variable "project_name" {
  description = "Nome do projeto"
  type        = string
  default     = "cloudops-lab"
}

variable "environment" {
  description = "Ambiente do laboratório"
  type        = string
  default     = "lab"
}

variable "ec2_role_name" {
  description = "Nome da IAM Role usada pela EC2"
  type        = string
  default     = "role-ec2-cloudops-lab"
}