resource "aws_lb" "alb" {
    name = var.alb_name
    internal = false
    load_balancer_type = "application"

    security_groups = [var.alb_sg_id]
    subnets = var.public_subnet_ids
    enable_deletion_protection = false
    tags = var.alb_tags
}


resource "aws_lb_target_group" "tg" {
  name     = var.target_group_name
  port     = var.target_group_port
  protocol = var.target_group_protocol
  vpc_id   = var.vpc_id

  health_check {
    path                = var.health_check_path
    protocol            = var.target_group_protocol
    matcher             = "200"
    interval            = 30
    timeout             = 5
    healthy_threshold   = 2
    unhealthy_threshold = 2
  }

  tags = var.target_group_tags
}   




resource "aws_lb_listener" "http_listener" {
  load_balancer_arn = aws_lb.alb.arn
  port              = var.listener_port
  protocol          = var.listener_protocol

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tg.arn
  }

  tags = var.listener_tags
}