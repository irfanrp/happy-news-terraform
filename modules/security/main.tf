resource "aws_security_group" "cms_ec2" {
  name   = "cms-app-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = var.rdp_allowed_ip
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "CmsAppSecurityGroup"
  }
}

resource "aws_security_group" "fin_ec2" {
  name   = "fin-app-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = var.rdp_allowed_ip
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "FinAppSecurityGroup"
  }
}

# DB Security Group for CmsDb: allow Postgres from CmsApp and FinApp
resource "aws_security_group" "cms_db" {
  name   = "content-db-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port                = 5432
    to_port                  = 5432
    protocol                 = "tcp"
    security_groups          = [aws_security_group.cms_ec2.id, aws_security_group.fin_ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ContentDbSecurityGroup"
  }
}

# DB Security Group for FinDb: allow Postgres only from FinApp
resource "aws_security_group" "fin_db" {
  name   = "finance-db-sg"
  vpc_id = var.vpc_id

  ingress {
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.fin_ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "FinanceDbSecurityGroup"
  }
}
