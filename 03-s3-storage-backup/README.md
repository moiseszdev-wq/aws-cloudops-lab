# Módulo 03 — S3 Storage e Backup

Cria um bucket S3 privado para o laboratório, com:

- bloqueio completo de acesso público;
- versionamento habilitado;
- criptografia SSE-S3 (`AES256`);
- policy com acesso a objetos anexada à IAM Role da EC2.

O nome do bucket inclui o ID da conta AWS para garantir unicidade.

## Pré-requisitos

- AWS CLI configurada com o perfil `moises-admin`;
- IAM Role definida em `ec2_role_name` já existente.

## Execução

```bash
terraform init
terraform fmt
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

Ao finalizar o laboratório:

```bash
terraform destroy
```

> O bucket usa `force_destroy = true`; ao destruir a infraestrutura, os objetos e versões armazenados também podem ser removidos.
