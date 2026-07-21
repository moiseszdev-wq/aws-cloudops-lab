# AWS CloudOps Lab

Projeto pessoal de aprendizado e portfólio para praticar AWS com cenários próximos de ambientes reais, usando Console AWS e Infrastructure as Code com Terraform.

## Objetivos

- Praticar fundamentos de AWS
- Comparar criação manual via Console com criação via Terraform
- Aprender IAM, EC2, Security Groups, S3, VPC, RDS e CloudWatch
- Documentar decisões técnicas e boas práticas
- Simular operações comuns de infraestrutura em empresas

## Módulos

| Módulo | Tema | Status |
|---|---|---|
| 00 | Budget, IAM e MFA | Em andamento |
| 01 | EC2 via Console | Concluído |
| 02 | EC2 via Terraform | Em andamento |
| 03 | S3 Storage e Backup | Pendente |
| 04 | VPC customizada | Pendente |
| 05 | RDS PostgreSQL | Pendente |
| 06 | App Docker + RDS | Pendente |
| 07 | CloudWatch Monitoring | Pendente |

## Módulo atual: EC2 com Terraform

Este módulo cria:

- 1 instância EC2 Amazon Linux 2023
- 1 Security Group liberando HTTP na porta 80
- Docker instalado via user_data
- Container Nginx publicado na porta 80
- Tags de organização do projeto

## Comandos principais

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform plan -out=tfplan
terraform apply tfplan
terraform output
terraform state list
terraform state show aws_instance.terraform_ec2
terraform destroy