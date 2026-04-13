# General Variables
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


# host zone name
variable "zone_name" {
  type = string
}

variable "subdomain_fqdn" {
  type = string
}

# alb dns address
variable "alb_dns_address" {
  type = string
}
variable "alb_zone_id" {
  type = string
}