variable "vpc_name" {
  type    = string
  default = "VPC"
}

variable "vpc_cidr" {
  type    = string
  default = "10.1.0.0/16"
}

variable "tags" {
  type = map(string)
}

# General Variables
variable "project" {
  type = string
}
variable "region" {
  type = string
}
variable "environment" {
  type = string
}