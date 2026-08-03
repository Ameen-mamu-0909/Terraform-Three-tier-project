output "alb_id" {
  value = aws_lb.alb.id
}

output "alb_arn" {
  value = aws_lb.alb.arn
}

output "alb_dns_name" {
  value = aws_lb.alb.dns_name
} 

output "target_group_arn" {
  value = aws_lb_target_group.tg.arn
}

output "target_group_name" {
  value = aws_lb_target_group.tg.name
} 

output "listener_arn" {
  value = aws_lb_listener.http_listener.arn
} 