output "asg_name" {
  value = aws_autoscaling_group.web.name
}

output "asg_arn" {
  value = aws_autoscaling_group.web.arn
}