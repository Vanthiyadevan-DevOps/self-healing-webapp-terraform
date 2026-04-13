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

variable "instance_sg_name" {
  type    = string
  default = "Instance"
}

variable "instance_sg_desc" {
  type    = string
  default = "Launch Template Instance Security Group"
}

variable "protocol" {
  type    = string
  default = "tcp"
}
variable "ssh_port" {
  type    = number
  default = 22
}
variable "my_ip" {
  type      = string
  sensitive = true
}
variable "all_traffic" {
  type    = string
  default = "0.0.0.0/0"
}


# alb security group
variable "alb_sg_name" {
  type    = string
  default = "ALB"
}
variable "alb_sg_desc" {
  type    = string
  default = "Application Loadbalance SG"
}
variable "ipv6" {
  type    = string
  default = "::/0"
}
variable "http_port" {
  type    = number
  default = 80
}
variable "https_port" {
  type    = number
  default = 443
}