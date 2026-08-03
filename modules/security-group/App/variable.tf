variable "app_sg_name" {
    type = string
    default = "app-security-group"
} 

variable "vpc_id" {
    type = string
    default = "vpc-05259b62d13d8ddba"
} 

variable "ingress_from_port" {
    type = number
    default = 80
} 

variable "ingress_to_port" {
    type = number
    default = 80
}  

variable "ingress_protocol" {
    type = string
    default = "tcp"   #HTTP
}

variable "ingress_cidr_blocks" {
    type = list(string)
    default = ["0.0.0.0/0"]
} 

variable "egress_from_port" {
    type = number
    default = 0
} 

variable "egress_to_port" {
    type = number
    default = 0 
}  

variable "egress_protocol" {
    type = string
    default = "-1"
}

variable "egress_cidr_blocks" {
    type = list(string)
    default = ["0.0.0.0/0"]
}  

variable "app_sg_tags" {
    type = map(string)
    default = {
        Name = "app-sg-group"
    }
}  