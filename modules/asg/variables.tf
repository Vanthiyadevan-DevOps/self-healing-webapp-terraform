# General variables
variable "project" {
  type = string
}
variable "environment" {
  type = string
}
variable "region" {
  type = string
}

# ASG variables
variable "asg_name" {
  type    = string
  default = "ASG"
}
variable "desired_capacity" {
  type    = number
  default = 2
}
variable "max_size" {
  type    = number
  default = 2
}
variable "min_size" {
  type    = number
  default = 1
}
variable "tag_name" {
  type    = string
  default = "Name"
}
variable "tag_value" {
  type    = string
  default = "self-healing"
}

# policy variables
variable "cpu_thresh_value" {
  type    = string
  default = "50.0"
}
variable "target_track_cpu_policy_name" {
  type    = string
  default = "self-healing-CPU-Thresh-Policy"
}
# subnet
variable "subnet_ids" {
  type = list(string)
}
# launch template 
variable "launch_template_id" {
  type = string
}
# variable "launch_template_name" {
#   type = string
# }
variable "launch_template_version" {
  type = string
}

# target group
variable "tg_arn" {
  type = string
}

# schedule variable
variable "office_time_scale_out_name" {
  type    = string
  default = "self-healing-asg-office-scale-out-policy"
}
variable "office_time_scale_in_name" {
  type    = string
  default = "self-healing-asg-office-scale-in-policy"
}


# asg policy name
variable "alb_request_count_policy_name" {
  type    = string
  default = "ALB-Request-policy"
}

# lb arn variables
# variable "lb_arn_suffix" {
#   type = string
# }
# variable "lb_tg_grp_arn_suffix" {
#   type = string
# }

# sns topic arn
variable "topic_arn" {
  type = string
}