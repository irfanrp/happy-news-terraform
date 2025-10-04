variable "db_name" {
  description = "Database name"
  type        = string
}

variable "db_username" {
  description = "Master username for RDS"
  type        = string
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for RDS"
  type        = list(string)
}

variable "vpc_security_group_ids" {
  description = "Security groups to attach to the RDS cluster"
  type        = list(string)
  default     = []
}

variable "instance_class" {
  description = "Instance class for Aurora cluster instances"
  type        = string
  default     = "db.t3.medium"
}

variable "instance_identifier_prefix" {
  description = "Prefix for Aurora instance identifiers to avoid collisions"
  type        = string
  default     = "db-instance-"
}

variable "cluster_identifier" {
  description = "Explicit identifier for the Aurora cluster"
  type        = string
  default     = "aurora-cluster"
}

variable "instance_count" {
  description = "Number of Aurora cluster instances (1 = writer only)"
  type        = number
  default     = 1
}
