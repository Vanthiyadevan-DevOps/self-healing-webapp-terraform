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
  default = "stage"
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
  type = string
}

variable "my_ip" {
  type    = string
  default = "122.171.23.238/32"
}


# acm certificate variables
variable "root_domain" {
  type = string
}
variable "sub_domain" {
  type    = string
  default = "stage"
}

# sns topic subsctiption mail id
variable "sns_email_endpoint" {
  type = string
}