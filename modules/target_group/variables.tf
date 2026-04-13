# general tags and env variables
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


# input variables
variable "vpc_id" {
  description = "where the target group will be created"
  type        = string
}

# target group
variable "tg_name" {
  type    = string
  default = "TG"
}
variable "target_type" {
  description = "Target type: instance, ip, or lambda. You requested instance"
  type        = string
  default     = "instance"

  validation {
    condition     = contains(["instance", "ip", "lambda"], lower(var.target_type))
    error_message = "targe must be 'instance' for this application"
  }
}
variable "protocol" {
  description = "Target group protocol for ALB (HTTP or HTTPS)"
  type        = string
  default     = "HTTP"

  validation {
    condition     = contains(["HTTP", "HTTPS"], upper(var.protocol))
    error_message = "Protocol must be HTTP or HTTPS for ALB target group"
  }
}

variable "http_port" {
  type    = number
  default = 80
}
variable "health_check_path" {
  description = "Health check path for HTTP/HTTPS health checks."
  type        = string
  default     = "/"
}
variable "health_check_interval" {
  description = "Health check interval in seconds."
  type        = number
  default     = 30
}
variable "health_check_timeout" {
  description = "Health check timeout in seconds"
  type        = number
  default     = 5
}
variable "health_check_matcher" {
  description = "HTTP success codes for the health check matcher"
  type        = string
  default     = "200-399"
}
variable "deregistration_delay" {
  description = "Time in seconds to wait before deregistering a target"
  type        = number
  default     = 30
}
variable "healthy_threshold" {
  description = "Number of consective health checks success before considering targer healthy"
  type        = number
  default     = 3
}
variable "unhealthy_threshold" {
  description = "Number of consecutive health check failures before considering target unhealthy"
  type        = number
  default     = 3
}