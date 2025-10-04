data "aws_ami" "windows" {
  most_recent = true
  owners      = ["801119661308"] # Amazon Windows AMIs

  filter {
    name   = "name"
    values = ["Windows_Server-2019-English-Full-Base-*"]
  }
}

resource "tls_private_key" "this" {
  count     = var.key_name == "" ? 1 : 0
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "random_id" "kp" {
  count       = var.key_name == "" ? 1 : 0
  byte_length = 2
}

resource "aws_key_pair" "this" {
  count      = var.key_name == "" ? 1 : 0
  key_name   = "generated-${random_id.kp[0].hex}"
  public_key = tls_private_key.this[0].public_key_openssh
}

resource "aws_instance" "this" {
  ami           = var.ami_id != "" ? var.ami_id : data.aws_ami.windows.id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  key_name      = var.key_name != "" ? var.key_name : (length(aws_key_pair.this) > 0 ? aws_key_pair.this[0].key_name : null)
  vpc_security_group_ids = var.security_group_ids
  user_data     = var.user_data

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    encrypted             = var.root_volume_encrypted
    delete_on_termination = var.root_volume_delete_on_termination
  }

  tags = {
    Name = var.name
  }
}
