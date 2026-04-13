# local tags variable
variable "tags" {
  type = map(string)
}

variable "project" {
  type = string
}
variable "environment" {
  type = string
}
# vpc id
variable "vpc_id" {
  type = string
}

variable "bool" {
  type    = bool
  default = true
}

variable "pub_subenet_cidrs" {
  type    = list(string)
  default = ["10.1.1.0/24", "10.1.2.0/24"]
}


