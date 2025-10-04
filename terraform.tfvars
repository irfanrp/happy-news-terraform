aws_region          = "us-east-1"
vpc_cidr            = "10.0.0.0/24"
availability_zones  = ["us-east-1a", "us-east-1b"]
public_subnets      = ["10.0.0.0/28", "10.0.0.16/28"]
private_subnets     = ["10.0.0.64/26", "10.0.0.128/26"]
rdp_allowed_ip      = ["210.245.32.84/32","103.139.10.153/32"]

# leave empty to auto-pick latest Windows Server 2019 AMI in region
ami_id              = ""
key_name            = ""
instance_type       = "t3.micro"
root_volume_size    = 30
root_volume_type    = "gp3"
root_volume_encrypted = true
root_volume_delete_on_termination = true

db_name             = "appdb"
db_username         = "appowner"
db_password         = "Password123!"
rds_instance_class  = "db.t3.medium"

