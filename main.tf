module "vpc" {
  source             = "./modules/vpc"
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  public_subnets     = var.public_subnets
  private_subnets    = var.private_subnets
  common_tags        = var.common_tags
}

module "security" {
  source        = "./modules/security"
  vpc_id        = module.vpc.vpc_id
  rdp_allowed_ip = var.rdp_allowed_ip
  common_tags    = var.common_tags
}

module "cms_app" {
  source              = "./modules/ec2"
  subnet_id           = element(module.vpc.public_subnet_ids, 0)
  security_group_ids  = [module.security.cms_ec2_sg_id]
  ami_id              = var.ami_id
  key_name            = var.key_name
  instance_type       = var.instance_type
  name                = "CmsApp"
  user_data           = <<-EOT
    <powershell>
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    choco install postgresql14 --yes --no-progress
    </powershell>
  EOT
  root_volume_size                   = var.root_volume_size
  root_volume_type                   = var.root_volume_type
  root_volume_encrypted              = var.root_volume_encrypted
  root_volume_delete_on_termination  = var.root_volume_delete_on_termination
  common_tags                        = var.common_tags
}

module "fin_app" {
  source              = "./modules/ec2"
  subnet_id           = element(module.vpc.public_subnet_ids, 1)
  security_group_ids  = [module.security.fin_ec2_sg_id]
  ami_id              = var.ami_id
  key_name            = var.key_name
  instance_type       = var.instance_type
  name                = "FinApp"
  user_data           = <<-EOT
    <powershell>
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    choco install postgresql14 --yes --no-progress --params '"/Password:unused /NoServer"'
    $env:Path += ";C:\Program Files\PostgreSQL\14\bin"
    [Environment]::SetEnvironmentVariable("Path", $env:Path, [System.EnvironmentVariableTarget]::Machine)
    </powershell>
  EOT
  root_volume_size                   = var.root_volume_size
  root_volume_type                   = var.root_volume_type
  root_volume_encrypted              = var.root_volume_encrypted
  root_volume_delete_on_termination  = var.root_volume_delete_on_termination
  common_tags                        = var.common_tags
}

module "content_db" {
  source                 = "./modules/rds"
  private_subnet_ids     = module.vpc.private_subnet_ids
  vpc_security_group_ids = [module.security.cms_db_sg_id]
  db_name                = var.db_name
  db_username            = var.db_username
  db_password            = var.db_password
  instance_class         = var.rds_instance_class
  cluster_identifier     = "content-db"
  instance_identifier_prefix = "content-db-"
  instance_count         = 1
  common_tags            = var.common_tags
}

module "finance_db" {
  source                 = "./modules/rds"
  private_subnet_ids     = module.vpc.private_subnet_ids
  vpc_security_group_ids = [module.security.fin_db_sg_id]
  db_name                = "findb"
  db_username            = var.db_username
  db_password            = var.db_password
  instance_class         = var.rds_instance_class
  cluster_identifier     = "finance-db"
  instance_identifier_prefix = "finance-db-"
  instance_count         = 1
  common_tags            = var.common_tags
}
