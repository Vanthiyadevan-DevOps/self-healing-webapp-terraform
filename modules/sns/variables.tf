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

# topic variables
variable "asg_metric_thres_topic" {
  type    = string
  default = "SNS-topic"
}

variable "sns_email_endpoint" {
  type = string
}