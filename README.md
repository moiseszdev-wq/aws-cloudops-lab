# AWS CloudOps Lab

Laboratório pessoal de AWS e Terraform, organizado em módulos independentes.

## Laboratórios

| Módulo | Tema | Diretório |
| --- | --- | --- |
| 02 | EC2 com Docker e Nginx | [`02-ec2-terraform`](./02-ec2-terraform/) |
| 03 | S3 privado para storage e backup | [`03-s3-storage-backup`](./03-s3-storage-backup/) |

Cada diretório contém sua própria configuração Terraform e documentação. Arquivos locais de estado, planos e o diretório `.terraform` não são versionados.

## Uso

Entre no diretório do laboratório desejado e execute:

```bash
terraform init
terraform fmt
terraform validate
terraform plan
```

Revise o plano antes de executar `terraform apply`.
