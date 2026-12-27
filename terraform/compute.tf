resource "aws_launch_template" "app" {
  name_prefix            = "${local.common_name}-app-"
  image_id               = data.aws_ami.amazon_linux.id
  instance_type          = var.app_instance_type
  vpc_security_group_ids = [aws_security_group.app.id]
  iam_instance_profile {
    name = aws_iam_instance_profile.app.name
  }
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  user_data = base64encode(templatefile("${path.module}/../scripts/user_data.sh", {
    app_source          = file("${path.module}/../application/app.py")
    requirements_source = file("${path.module}/../application/requirements.txt")
    db_host             = aws_db_instance.mysql.address
    db_name             = var.db_name
    db_username         = var.db_username
    db_password         = random_password.db.result
  }))
  block_device_mappings {
    device_name = "/dev/xvda"
    ebs {
      volume_size           = 8
      volume_type           = "gp3"
      encrypted             = true
      delete_on_termination = true
    }
  }
  tag_specifications {
    resource_type = "instance"
    tags = {
      Name = "${local.common_name}-app-instance"
      Tier = "application"
    }
  }
  depends_on = [aws_iam_role_policy_attachment.ssm_core]
}
resource "aws_autoscaling_group" "app" {
  name                      = "${local.common_name}-asg"
  min_size                  = var.asg_min_size
  desired_capacity          = var.asg_desired_capacity
  max_size                  = var.asg_max_size
  vpc_zone_identifier       = [for subnet in aws_subnet.app : subnet.id]
  target_group_arns         = [aws_lb_target_group.app.arn]
  health_check_type         = "ELB"
  health_check_grace_period = 240
  wait_for_capacity_timeout = "15m"
  launch_template {
    id      = aws_launch_template.app.id
    version = aws_launch_template.app.latest_version
  }
  instance_refresh {
    strategy = "Rolling"
    preferences {
      min_healthy_percentage = 50
      instance_warmup        = 180
    }
  }
  tag {
    key                 = "Name"
    value               = "${local.common_name}-app-instance"
    propagate_at_launch = true
  }
  tag {
    key                 = "Project"
    value               = var.project_name
    propagate_at_launch = true
  }
  depends_on = [
    aws_lb_listener.http,
    aws_db_instance.mysql,
    aws_route.app_nat
  ]
  lifecycle {
    ignore_changes = [desired_capacity]
  }
}
resource "aws_autoscaling_policy" "cpu_target_tracking" {
  name                   = "${local.common_name}-cpu-target-tracking"
  policy_type            = "TargetTrackingScaling"
  autoscaling_group_name = aws_autoscaling_group.app.name
  target_tracking_configuration {
    predefined_metric_specification {
      predefined_metric_type = "ASGAverageCPUUtilization"
    }
    target_value = 50.0
  }
}
