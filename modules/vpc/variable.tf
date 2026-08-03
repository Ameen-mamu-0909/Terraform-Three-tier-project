variable "vpc_cidr" {
    type = string
    default = "10.0.0.0/16"
} 

variable "project_name" {
    type = string
    default = "Terraform" 
}

variable "environment" {
    type = string
    default = "project-dev"
} 

variable "vpc_tags" {
    type = map(string)
    default = {} 
}

variable "igw_tags" {
    type = map(string)

    default = {
        Name = "Main-gate"
    }
}   

variable "public_subnet_cidrs" {
    type = list(string)
    default = [
        "10.0.1.0/24",
        "10.0.2.0/24"
    ]
}

variable "availability_zones" {
    type = list(string)
    default = [
        "us-east-1a",
        "us-east-1b"
    ]
} 

variable "tags" {
    type = map(string) 
    default = {}
} 

variable "private_subnet_app_cidrs" {
    type = list(string)
    default = [
        "10.0.3.0/24",
        "10.0.4.0/24"
    ]
}

variable "zone_ids" {
    type = list(string)
    default = [
        "us-east-1a",
        "us-east-1b"
    ]
}

variable "app_tags" {
    type = map(string)
    default = {}
}  

variable "private_subnet_db_cidrs" {
    type = list(string)
    default = [
        "10.0.5.0/24",
        "10.0.6.0/24"
    ]
} 

variable "zone_id" {
    type = list(string)
    default = [
        "us-east-1a",
        "us-east-1b"
    ]
} 

variable "db_tags" {
    type = map(string)
    default = {} 
} 

variable "eip_tags" {
    type = map(string)
    default = {
        Name = "Elastic-ip"
    }
}

variable "nat_tags" {
    type = map(string)
    default = {
        Name = " nat-gateway"
    }
}

variable "public_route_table" {
    type = map(string)
    default = {
        Name = "public-route-table"
    }
}

variable "private_route_table_app" {
    type = map(string)
    default = {
        Name = "private-route-table-app"
    }
}

variable "private_route_table_db" {
    type = map(string)
    default = {
        Name = "private-route-table-db"
    }
} 