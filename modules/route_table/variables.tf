variable "vpc_id" {
  type = string
}

variable "gateway_id" {
  type = string
}

variable "subnet_ids" {
  type = map(string)
}

variable "all_traffic" {
  type    = string
  default = "0.0.0.0/0"
}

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