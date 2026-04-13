locals {
  target_track_cpu_policy_name = "${var.project}-${var.environment}-${var.region}-CPU-Thresh"
  office_time_scale_in_name    = "${var.project}-${var.environment}-${var.region}-scale-in"
  office_time_scale_out_name   = "${var.project}-${var.environment}-${var.region}-scale-out"
}

# -----------------------------------------
# Auto Scaling Group (ASG) Creation
# -----------------------------------------
resource "aws_autoscaling_group" "self_healing" {
  name                = "${var.project}-${var.environment}-${var.region}-${var.asg_name}"
  vpc_zone_identifier = var.subnet_ids

  desired_capacity = var.desired_capacity
  max_size         = var.max_size
  min_size         = var.min_size

  health_check_type         = "ELB"
  health_check_grace_period = 120

  launch_template {
    id      = var.launch_template_id # Either id or name, both are make conflict
    version = var.launch_template_version
  }

  target_group_arns = [var.tg_arn]

  termination_policies = ["OldestLaunchTemplate"]


  tag {
    key                 = var.tag_name
    value               = "${var.environment}-${var.tag_value}"
    propagate_at_launch = true
  }

  lifecycle {
    ignore_changes = [min_size, max_size, desired_capacity]
  }

}

# -----------------------------------------
# Auto Scaling Group Notification Creation
# -----------------------------------------
resource "aws_autoscaling_notification" "asg_notification" {
  group_names = [aws_autoscaling_group.self_healing.name]
  topic_arn   = var.topic_arn

  notifications = [
    "autoscaling:EC2_INSTANCE_LAUNCH",
    "autoscaling:EC2_INSTANCE_TERMINATE",
    "autoscaling:EC2_INSTANCE_LAUNCH_ERROR",
    "autoscaling:EC2_INSTANCE_TERMINATE_ERROR",
  ]
}

# ------------------------------------------------
#  ASG Step Scaling Policy CUPUtilization 50%
# ------------------------------------------------
# step out
resource "aws_autoscaling_policy" "step_out" {
  autoscaling_group_name    = aws_autoscaling_group.self_healing.name
  name                      = "${var.project}-${var.environment}-${var.region}-step-out-policy"
  policy_type               = "StepScaling"
  adjustment_type           = "ChangeInCapacity"
  estimated_instance_warmup = 300

  step_adjustment {
    metric_interval_lower_bound = 0
    scaling_adjustment          = 1
  }
}

# step in
resource "aws_autoscaling_policy" "step_in" {
  autoscaling_group_name    = aws_autoscaling_group.self_healing.name
  name                      = "${var.project}-${var.environment}-${var.region}-step-in-policy"
  policy_type               = "StepScaling"
  adjustment_type           = "ChangeInCapacity"
  estimated_instance_warmup = 300

  step_adjustment {
    metric_interval_upper_bound = 0
    scaling_adjustment          = -1
  }
}

# ------------------------------------------------
#  ASG Target Tracking Policy CUPUtilization 50%
# ------------------------------------------------
# resource "aws_autoscaling_policy" "target_track_policy_cpu_thresh" {
#   name                      = var.target_track_cpu_policy_name
#   autoscaling_group_name    = aws_autoscaling_group.self_healing.name
#   policy_type               = "TargetTrackingScaling"
#   estimated_instance_warmup = 60

#   target_tracking_configuration {
#     predefined_metric_specification {
#       predefined_metric_type = "ASGAverageCPUUtilization"
#     }
#     target_value = var.cpu_thresh_value
#   }
# }

# -------------------------------------------------------
#  ASG Target Tracking Policy ALBRequestCountPerTarget 
# -------------------------------------------------------
# resource "aws_autoscaling_policy" "alb_request_count" {
#   name = var.alb_request_count_policy_name
#   autoscaling_group_name = aws_autoscaling_group.self_healing.name

#   policy_type = "TargetTrackingScaling"

#   target_tracking_configuration {
#     predefined_metric_specification {
#       predefined_metric_type = "ALBRequestCountPerTarget"
#       resource_label = "${var.lb_arn_suffix}/${var.lb_tg_grp_arn_suffix}"
#     }
#     target_value = 100
#   } 
# }

# ------------------------------------------------
# Scheduled scaling (Asia/Kolkata)
# Office hours: min 2 max 4 desired 3 at 9AM
# After 6PM:     min 1 max 2 desired 2 at 6PM
# ------------------------------------------------
# Scale Out Time Office Time 9:00AM
resource "aws_autoscaling_schedule" "office_time_scale_out" {
  autoscaling_group_name = aws_autoscaling_group.self_healing.name
  scheduled_action_name  = var.office_time_scale_out_name

  min_size         = -1
  max_size         = 4
  desired_capacity = 3

  recurrence = "0 9 * * 1-5"
  time_zone  = "Asia/Kolkata"
}

# Scale In Time Office Time 6:00PM
resource "aws_autoscaling_schedule" "office_time_scale_in" {
  autoscaling_group_name = aws_autoscaling_group.self_healing.name
  scheduled_action_name  = var.office_time_scale_in_name

  min_size         = -1
  max_size         = 2
  desired_capacity = 2

  recurrence = "0 18 * * 1-5"
  time_zone  = "Asia/Kolkata"
}