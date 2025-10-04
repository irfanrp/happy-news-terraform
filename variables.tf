variable "aws_region" {
  type    = string
  default = "us-east-2"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "availability_zones" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b"]
}

variable "public_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.4.0/24"]
}

variable "private_subnets" {
  type    = list(string)
  default = ["10.0.2.0/24", "10.0.3.0/24"]
}

variable "rdp_allowed_ip" {
  type    = list(string)
  default = ["210.245.32.84/32"]
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "db_password" {
  type      = string
  default   = "Password123!"
  sensitive = true
}

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "ami_id" {
  type    = string
  default = "ami-0c55b159cbfafe1f0"
}

variable "key_name" {
  type    = string
  default = "default-key"
}

variable "rds_instance_class" {
  type    = string
  default = "db.t3.medium"
}

variable "root_volume_size" {
  type    = number
  default = 50
}

variable "root_volume_type" {
  type    = string
  default = "gp3"
}

variable "root_volume_encrypted" {
  type    = bool
  default = true
}

variable "root_volume_delete_on_termination" {
  type    = bool
  default = true
}

variable "common_tags" {
  description = "Default tags applied to all resources via provider default_tags"
  type        = map(string)
  default = {
    Project     = "happy-news"
    Environment = "dev"
    ManagedBy   = "terraform"
  }
}
