output "vpc_id" {
  value = module.vpc.vpc_id
}
output "igw_id" {
  value = module.igw.gateway_id
}

output "launch_template_id" {
  value = module.launch_template.launch_template_id
}

output "target_group_name" {
  value = module.target_group.tg_name
}

# ALB arn and dns address
output "alb_arn" {
  value = module.load_balancer.alb_arn
}
output "alb_dns_address" {
  value = module.load_balancer.alb_dns_address
}

# ASG 
output "asg_id" {
  value = module.auto_scaling.asg_id
}

# Security Group
output "instance_sg_id" {
  value = module.security_grp.instance_sg_id
}
output "alb_sg_id" {
  value = module.security_grp.alb_sg_id
}

# subnets id's
output "subnet_ids" {
  value = module.subnet[*].subnet_ids
}

# scaling policy name
# output "target_track_cpu_policy_name" {
#   value = module.auto_scaling.target_track_cpu_policy_name
# }

output "scheduled_action_name_scale_out" {
  value = module.auto_scaling.scheduled_action_name_scale_out
}

output "scheduled_action_name_scale_in" {
  value = module.auto_scaling.scheduled_action_name_scale_in
}


# acm name
output "acm_domain_name" {
  value = module.certificate.domain_name
}
output "acm_cert_arn" {
  value = module.certificate.acm_cert_arn
}

# cloudwatch alarm name's
output "cpu_high" {
  value = module.cloudwatch.cpu_high_arm_name
}
output "cpu_low" {
  value = module.cloudwatch.cpu_low_arm_name
}

# iam instance profile name & role name
output "instance_profile_name" {
  value = module.iam.instance_profile_name
}

output "role_name" {
  value = module.iam.instance_role_name
}

# log bucket name & policy id
output "alb_log_bucket_name" {
  value = module.bucket.alb_access_log_bucket_name
}

output "bucket_policy_id" {
  value = module.bucket.bucket_policy_id
}

# sns topic arn & topic sub
output "topic_arn" {
  value = module.notification.topic_arn
}
output "subscription_id" {
  value = module.notification.subscription_id
}


# route53 
output "host_zone_name" {
  value = module.dns_host.host_zone_name
}

# step scale arn's
output "step_out_policy_arn" {
  value = module.auto_scaling.step_out_policy_arn
}

output "step_in_policy_arn" {
  value = module.auto_scaling.step_in_policy_arn
}