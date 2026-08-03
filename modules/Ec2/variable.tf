variable "launch_template_name" {
  type    = string
  default = "three-tier-launch-template"
}

variable "ami_id" {
  type    = string
  default = "ami-02b64aa047cb5edf5"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type    = string
  default = "project"
}

variable "web_sg_id" {
  type = string
  default = "sg-02540758b06238043"
}

variable "user_data" {
  type        = string
  description = "User data script to bootstrap the EC2 instance"

  default = <<-EOF
#!/bin/bash
yum update -y
yum install -y httpd
systemctl enable httpd
systemctl start httpd
echo "<h1>Welcome to Three Tier Application</h1>" > /var/www/html/index.html
EOF
}

variable "instance_tags" {
  type = map(string)

  default = {
    Name        = "three-tier-web"
    Environment = "dev"
    Project     = "three-tier-architecture"
  }
}