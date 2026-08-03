module "security_group" {
  source = "./modules/security-group"

  vpc_id = module.vpc.vpc_id
}

module "load_balancer" {
  source = "./modules/Load-balancer"

  vpc_id = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
  alb_sg_id = module.security_group.alb_sg_id
}


module "ec2" {
  source = "./modules/Ec2"

  launch_template_name = var.launch_template_name
  ami_id   = var.ami_id
  instance_type = var.instance_type
  key_name = var.key_name
  web_sg_id = module.security_group.web_sg_id
} 

module "autoscaling" {
  source = "./modules/Auto-scaling"

  launch_template_id = module.ec2.launch_template_id
  target_group_arn = module.load_balancer.target_group_arn
  private_app_subnet_ids = module.vpc.private_app_subnet_ids
} 

module "rds" {
  source = "./modules/RDS"

  private_db_subnet_ids = module.vpc.private_db_subnet_ids
  db_sg_id = module.security_group.db_sg_id
}

module "vpc" {
  source = "./modules/vpc" 
}