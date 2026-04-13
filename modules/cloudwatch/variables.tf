# General variables
variable "tags" {
  type = map(string)
}

variable "project" {
  type = string
}

variable "environment" {
  type = string
}
variable "region" {
  type = string
}


# alram variables
variable "cpu_high_alram_name" {
  type    = string
  default = "CPU-Util-High"
}
variable "alram_high_description" {
  type    = string
  default = "CPU > 50% triggers step scale-out (+1) and SNS notify"
}
variable "thresh" {
  type    = number
  default = 50
}

variable "cpu_low_alram_name" {
  type    = string
  default = "CPU-Util-Low"
}
variable "alram_low_description" {
  type    = string
  default = "CPU < 30% triggers step scale-in (-1) and SNS notify"
}

# sns arn
variable "topic_arn" {
  type = string
}

# asg name
variable "asg_name" {
  type = string
}

# asg policy arn
# variable "scale_out_policy_arn" {
#   type = string
# }
# variable "scale_in_policy_arn" {
#   type = string
# }

# step scaling policy arn's 
variable "step_out_policy_arn" {
  type = string
}
variable "step_in_policy_arn" {
  type = string
}