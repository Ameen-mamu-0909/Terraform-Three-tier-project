variable "db_subnet_ids" {
  type = list(string)
  default = [
    "subnet-0f0fab0e3e4a8574e",
    "subnet-0cbd120e63a579764"
  ]
}

variable "db_sg_id" {
  type = string
  default = "sg-06544915fdc48481f"
}

variable "db_identifier" {
  type = string
  default = "three-tier-db"
}

variable "db_name" {
  type = string
  default = "projectdb"
}

variable "db_username" {
  type = string
  default = "admin"
}

variable "db_password" {
  description = "RDS Master Password"
  type = string
  sensitive = true
  default = "Admin12345"
}

variable "engine" {
  type = string
  default = "mysql"
}

variable "engine_version" {
  type = string
  default = "8.0"
}

variable "instance_class" {
  type = string
  default = "db.t3.micro"
}

variable "allocated_storage" {
  type = number
  default = 20 
}