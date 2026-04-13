variable "tags" {
  type = map(string)
}
variable "instance_type" {
  type    = string
  default = "t3.micro"
}
variable "key_name" {
  type = string
}
variable "security_grp_id" {
  type = string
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
variable "resource_type" {
  type    = string
  default = "instance"
}
variable "ami_id" {
  type    = string
  default = "ami-0b6c6ebed2801a5cb"
}


# instance profile name
variable "instance_profile_name" {
  type = string
}