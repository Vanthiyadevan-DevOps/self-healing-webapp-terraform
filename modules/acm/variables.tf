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

# certificate variables
variable "sub_domain" {
  type = string
}
variable "root_domain" {
  type = string
}

variable "include_wildcard_under_subdomain" {
  type    = bool
  default = false
}

variable "host_zone_id" {
  type = string
}
