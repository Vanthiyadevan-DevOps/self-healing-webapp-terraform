output "asg_id" {
  value = aws_autoscaling_group.self_healing.id
}

output "asg_name" {
  value = aws_autoscaling_group.self_healing.name
}

# output "target_track_cpu_policy_name" {
#   value = aws_autoscaling_policy.target_track_policy_cpu_thresh.name
# }

output "scheduled_action_name_scale_out" {
  value = aws_autoscaling_schedule.office_time_scale_out.scheduled_action_name
}

output "scheduled_action_name_scale_in" {
  value = aws_autoscaling_schedule.office_time_scale_in.scheduled_action_name
}

output "scale_out_policy_arn" {
  value = aws_autoscaling_schedule.office_time_scale_out.arn
}

output "scale_in_policy_arn" {
  value = aws_autoscaling_schedule.office_time_scale_in.arn
}

# step scaling policy arn's
output "step_out_policy_arn" {
  value = aws_autoscaling_policy.step_out.arn
}
output "step_in_policy_arn" {
  value = aws_autoscaling_policy.step_in.arn
}