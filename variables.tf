variable "project" {
  type    = string
  default = "self-healing"
}

variable "owner" {
  type    = string
  default = "DevOps"
}
variable "environment" {
  type    = string
  default = "dev"
}
variable "maintainer" {
  type    = string
  default = "Terraform"
}

variable "region" {
  type    = string
  default = "us-east-1"
}

variable "key_name" {
  type    = string
  default = ""
}

variable "my_ip" {
  type    = string
  default = ""
}


# acm certificate variables
variable "root_domain" {
  type    = string
  default = ""
}
variable "sub_domain" {
  type    = string
  default = "app"
}

# sns topic subsctiption mail id
variable "sns_email_endpoint" {
  type    = string
  default = ""
}