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


# role variables
variable "instance_role_name" {
  type    = string
  default = "SSM-Access"
}

# instance profile name
variable "instance_profile_name" {
  type    = string
  default = "ec2-profile"
}