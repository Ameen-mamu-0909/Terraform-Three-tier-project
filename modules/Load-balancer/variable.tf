variable "alb_name" {
    type = string
    default = "three-tier-alb"
} 

variable "vpc_id" {
    type = string
    default = "vpc-05259b62d13d8ddba"
}
 
variable "public_subnet_ids" {
    type = list(string)

    default = [
        "subnet-03f3924e905f914dc",
        "subnet-0f73bef151e88acf6"
    ]
}

variable "alb_sg_id" {
    type = string
    default = "sg-01d6259a65bdabbeb"  
}

variable "alb_tags" {
    type = map(string)
    default = {
        Name = "Load-balancer"
      }    
}


variable "target_group_name" {
  type    = string
  default = "three-tier-tg"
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

variable "target_group_tags" {
  type = map(string)

  default = {
    Name = "three-tier-target-group"
  }
} 

variable "listener_port" {
  type    = number
  default = 80
}

variable "listener_protocol" {
  type    = string
  default = "HTTP"
}

variable "listener_tags" {
  type = map(string)

  default = {
    Name = "alb-http-listener"
  }
}