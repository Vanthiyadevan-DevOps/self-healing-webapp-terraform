variable "project" {
  type = string
}

variable "environment" {
  type = string
}

variable "name" {
  description = "Base Resource Name like VPC, PUB-SUBET"
  type        = string
}

variable "attributes" {
  description = "Extra name parts like az, pub, web etc..."
  type        = list(string)
  default     = []
}

variable "delimiter" {
  type    = string
  default = "-"
}

variable "tags" {
  description = "Base/Common tags"
  type        = map(string)
  default     = {}
}

variable "extra_tags" {
  description = "Resource specific tags"
  type        = map(string)
  default     = {}
}

variable "name_tag_key" {
  type    = string
  default = "Name"
}