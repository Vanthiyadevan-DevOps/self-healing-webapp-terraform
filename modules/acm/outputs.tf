# domain name for route53 
output "domain_name" {
  value = aws_acm_certificate.acm_cert.domain_name
}
# ACM Certificate Arn
output "acm_cert_arn" {
  value = aws_acm_certificate.acm_cert.arn
}

# ACM validation arn for cerfificate issue to pass it to alb 443 listener
output "issued_cert_arn" {
  value = aws_acm_certificate_validation.issued.certificate_arn
}