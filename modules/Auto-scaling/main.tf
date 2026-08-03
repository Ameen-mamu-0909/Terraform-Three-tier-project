resource "aws_autoscaling_group" "web" {
  name = "three-tier-asg"
  min_size = var.min_size
  max_size = var.max_size
  desired_capacity = var.desired_capacity
  vpc_zone_identifier = var.private_subnet_ids

  target_group_arns = [var.target_group_arn]

  launch_template {
    id      = var.launch_template_id
    version = var.launch_template_version
  }

  health_check_type         = "ELB"
  health_check_grace_period = 300

  force_delete = true
  tag {

    key                 = "Name"
    value               = "Three-Tier-Web"
    propagate_at_launch = true

  }

}