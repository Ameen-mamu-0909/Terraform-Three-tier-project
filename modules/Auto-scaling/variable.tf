variable "launch_template_id" {
  type = string
  default = "lt-04a8fcfcc6e5712b8"
}

variable "launch_template_version" {
  type = number
  default = 1
}

variable "private_subnet_ids" {
  type = list(string)
  default = [
    "subnet-0a1bf42ceda8dcee6",
    "subnet-07b0fe5ff25951cbd"
  ]
}

variable "target_group_arn" {
  type = string 
  default = "arn:aws:elasticloadbalancing:us-east-1:403113722973:targetgroup/three-tier-tg/86a940fbb00386d3"
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 4
}

variable "desired_capacity" {
  type    = number
  default = 2
}