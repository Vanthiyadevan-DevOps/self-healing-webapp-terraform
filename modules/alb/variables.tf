# general tag variables
variable "tags" {
  type = map(string)
}
variable "vpc_id" {
  type = string
}

variable "project" {
  type = string
}
variable "environment" {
  type = string
}
variable "region" {

}


# load balacer variables
variable "alb_access_log_bucket" {
  type = string
}
variable "subnet_ids" {
  type = list(string)
}
variable "alb_name" {
  type    = string
  default = "ALB"
}
variable "alb_security_grp_ids" {
  type = string
}
variable "lb_type" {
  type    = string
  default = "application"
}

# listener variables
variable "http_listener_name" {
  type    = string
  default = "HTTP"
}
variable "https_listener_name" {
  type    = string
  default = "HTTPS"
}
variable "http_port" {
  type    = number
  default = 80
}
variable "https_port" {
  type    = number
  default = 443
}
variable "https_protocol" {
  type    = string
  default = "HTTPS"
}
variable "https_status_code" {
  type    = string
  default = "HTTP_301"
}

variable "acm_cert_arn" {
  type = string
}

# target group variables
variable "tg_arn" {
  type = string
}
variable "target_id" {
  type = string
}

