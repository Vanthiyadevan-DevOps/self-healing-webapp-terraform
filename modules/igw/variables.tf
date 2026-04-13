variable "vpc_id" {
  type = string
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