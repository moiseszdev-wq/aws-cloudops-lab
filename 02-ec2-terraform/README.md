# Módulo 02 — EC2 com Terraform

Cria uma instância EC2 Amazon Linux 2023 na VPC padrão, com:

- Security Group permitindo HTTP na porta 80;
- IAM Instance Profile existente (`role-ec2-cloudops-lab`);
- Docker e Nginx instalados pelo `user_data`;
- IP público e URL HTTP como outputs.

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

O perfil AWS usado para executar o Terraform deve ter permissão para consultar VPC, sub-redes, SSM e IAM, além de criar EC2 e Security Groups.
