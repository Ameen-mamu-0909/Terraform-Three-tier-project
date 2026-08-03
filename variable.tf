
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "ami_id" {
  type = string
  default = "ami-02b64aa047cb5edf5"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}


variable "launch_template_name" {
  type    = string
  default = "three-tier-launch-template"
}


variable "alb_name" {
  type    = string
  default = "three-tier-alb"
}

variable "target_group_name" {
  type    = string
  default = "three-tier-target-group"
}

variable "target_group_port" {
  type    = number
  default = 80
}

variable "target_group_protocol" {
  type    = string
  default = "HTTP"
}

variable "health_check_path" {
  type    = string
  default = "/"
}

variable "listener_port" {
  type    = number
  default = 80
}

variable "listener_protocol" {
  type    = string
  default = "HTTP"
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 4
}

variable "db_name" {
  type = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "db_instance_class" {
  type    = string
  default = "db.t3.micro"
}

variable "common_tags" {
  type = map(string)

  default = {
    Project     = "Terraform-Three-Tier-Project"
    Environment = "Development"
    ManagedBy   = "Terraform"
  }
}  
    
variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  type = list(string)

  default = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]
}

variable "private_app_subnet_cidrs" {
  type = list(string)

  default = [
    "10.0.3.0/24",
    "10.0.4.0/24"
  ]
}

variable "private_db_subnet_cidrs" {
  type = list(string)

  default = [
    "10.0.5.0/24",
    "10.0.6.0/24"
  ]
}

variable "availability_zones" {
  type = list(string)

  default = [
    "us-east-1a",
    "us-east-1b"
  ]
}

