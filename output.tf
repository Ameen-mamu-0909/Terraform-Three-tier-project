
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}

output "private_app_subnet_ids" {
  value = module.vpc.private_app_subnet_ids
}

output "private_db_subnet_ids" {
  value = module.vpc.private_db_subnet_ids
}


output "alb_sg_id" {
  value = module.security_group.alb_sg_id
}

output "web_sg_id" {
  value = module.security_group.web_sg_id
}

output "app_sg_id" {
  value = module.security_group.app_sg_id
}

output "db_sg_id" {
  value = module.security_group.db_sg_id
}


output "alb_arn" {
  value = module.load_balancer.alb_arn
}

output "alb_dns_name" {
  value = module.load_balancer.alb_dns_name
}

output "target_group_arn" {
  value = module.load_balancer.target_group_arn
}


output "launch_template_id" {
  value = module.ec2.launch_template_id
}

output "autoscaling_group_name" {
  value = module.autoscaling.autoscaling_group_name
}

output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "db_identifier" {
  value = module.rds.db_identifier
}