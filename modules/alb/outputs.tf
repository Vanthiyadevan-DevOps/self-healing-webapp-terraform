output "alb_dns_address" {
  value = aws_lb.alb.dns_name
}
output "alb_arn" {
  value = aws_lb.alb.arn
}
output "alb_zone_id" {
  value = aws_lb.alb.zone_id
}
output "http_80_listener_id" {
  value = aws_lb_listener.http_80_redirection.id
}
output "https_443_listener_id" {
  value = aws_lb_listener.https_443.id
}

output "lb_arn_suffix" {
  value = aws_lb.alb.arn_suffix
}

