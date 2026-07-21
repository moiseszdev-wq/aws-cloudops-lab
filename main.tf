data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "aws_ssm_parameter" "amazon_linux_2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

data "aws_iam_instance_profile" "ec2_profile" {
  name = "role-ec2-cloudops-lab"
}

resource "aws_security_group" "terraform_web" {
  name        = "cloudops-terraform-web"
  description = "Permite acesso HTTP publico para EC2 criada via Terraform"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description = "HTTP publico"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Saida liberada"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "sg-cloudops-terraform-web"
    Project     = var.project_name
    Environment = "lab"
    ManagedBy   = "terraform"
    Owner       = "moises"
  }
}

resource "aws_instance" "terraform_ec2" {
  ami                         = data.aws_ssm_parameter.amazon_linux_2023.value
  instance_type               = var.instance_type
  subnet_id                   = data.aws_subnets.default.ids[0]
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.terraform_web.id]
  iam_instance_profile        = data.aws_iam_instance_profile.ec2_profile.name
  user_data_replace_on_change = true

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y docker
              systemctl enable docker
              systemctl start docker

              docker run -d \
                --name cloudops-nginx \
                --restart unless-stopped \
                -p 80:80 \
                nginx:latest

              sleep 10

              docker exec -i cloudops-nginx sh -c 'cat > /usr/share/nginx/html/index.html' <<'HTML'
              <!DOCTYPE html>
              <html>
              <head>
                <title>CloudOps Lab - Terraform</title>
              </head>
              <body style="font-family: Arial; background:#182030; color:white; text-align:center; padding-top:80px;">
                <h1>CloudOps Lab</h1>
                <h2>EC2 criada via Terraform</h2>
                <p>Docker + Nginx rodando com sucesso.</p>
                <p>ManagedBy: terraform / moises</p>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name        = "cloudops-terraform-ec2"
    Project     = var.project_name
    Environment = "lab"
    ManagedBy   = "terraform"
    Owner       = "moises"
  }
}