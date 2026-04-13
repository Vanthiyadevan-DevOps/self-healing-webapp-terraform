output "host_zone_id" {
  value = aws_route53_zone.domain.zone_id
}
output "host_zone_name" {
  value = aws_route53_zone.domain.name
}