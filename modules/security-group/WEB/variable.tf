variable "web_sg_name" {
    type = string
    default = "web-security-group"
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

variable "ingress_cidr_blocks_http" {
    type = list(string)
    default = ["0.0.0.0/0"]
} 

variable "ingress_from_port_https" {
    type = number
    default = 443
} 

variable "ingress_to_port_https" {
    type = number
    default = 443
}  

variable "ingress_protocol_https" {
    type = string
    default = "tcp"   #HTTP
}

variable "ingress_cidr_blocks_https" {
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

variable "web_sg_tags" {
    type = map(string)
    default = {
        Name = "web-sg-group"
    }
}  