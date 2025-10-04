variable "vpc_cidr" {
  type = string
}

variable "availability_zones" {
  type = list(string)
}

variable "public_subnets" {
  type = list(string)
}

variable "private_subnets" {
  type = list(string)
}

variable "common_tags" {
  description = "Common tags applied to all VPC resources"
  type        = map(string)
  default     = {}
}