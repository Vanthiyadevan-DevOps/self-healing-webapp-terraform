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



# Bucket variables
variable "alb_access_log_bucket_name" {
  type    = string
  default = "alb-logs"
}

variable "boolen" {
  type    = bool
  default = true
}