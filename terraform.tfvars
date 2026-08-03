aws_region = "us-east-1"

ami_id               = "ami-xxxxxxxxxxxxxxxxx"
instance_type        = "t2.micro"
key_name             = "terraform-key"
launch_template_name = "three-tier-launch-template"

alb_name              = "three-tier-alb"
target_group_name     = "three-tier-target-group"
target_group_port     = 80
target_group_protocol = "HTTP"
health_check_path     = "/"

listener_port         = 80
listener_protocol     = "HTTP"


desired_capacity = 2
min_size         = 2
max_size         = 4


db_name           = "three_tier_db"
db_username       = "admin"
db_password       = "Admin@12345"
db_instance_class = "db.t3.micro"

common_tags = {
  Project     = "Terraform-Three-Tier-Project"
  Environment = "Development"
  ManagedBy   = "Terraform"
}

vpc_cidr = "10.0.0.0/16"

public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

private_app_subnet_cidrs = [
  "10.0.3.0/24",
  "10.0.4.0/24"
]

private_db_subnet_cidrs = [
  "10.0.5.0/24",
  "10.0.6.0/24"
]

availability_zones = [
  "us-east-1a",
  "us-east-1b"
] 