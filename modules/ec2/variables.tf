variable "ami_id" {
  description = "AMI ID untuk EC2 instance. Kosongkan untuk auto Windows lookup"
  type        = string
  default     = ""
}

variable "instance_type" {
  description = "Tipe instance EC2"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID instance created"
  type        = string
}

variable "security_group_ids" {
  description = "List security groups for EC2"
  type        = list(string)
}

variable "key_name" {
  description = "Name of SSH key pair"
  type        = string
  default     = ""
}

variable "availability_zones" {
   description = "value"
   type = list(string)
}

variable "name" {
  description = "Instance name tag"
  type        = string
}

variable "user_data" {
  description = "Optional user_data script to run on instance boot"
  type        = string
  default     = ""
}

variable "root_volume_size" {
  description = "Root EBS volume size in GiB"
  type        = number
  default     = 50
}

variable "root_volume_type" {
  description = "Root EBS volume type (gp3/gp2/io1/etc)"
  type        = string
  default     = "gp3"
}

variable "root_volume_encrypted" {
  description = "Whether the root EBS volume is encrypted"
  type        = bool
  default     = true
}

variable "root_volume_delete_on_termination" {
  description = "Delete root EBS on instance termination"
  type        = bool
  default     = true
}