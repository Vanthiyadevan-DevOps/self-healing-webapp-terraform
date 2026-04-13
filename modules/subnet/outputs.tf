output "subnet_ids" {
  description = "Public subnet IDs keyed by AZ"
  value       = { for k, s in aws_subnet.public : k => s.id }
}