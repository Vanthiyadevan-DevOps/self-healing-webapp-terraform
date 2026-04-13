locals {
  subdomain_fqdn = "${var.sub_domain}.${var.root_domain}"
}
# -----------------------------------------
# ACM Certificate Creation 
# -----------------------------------------
resource "aws_acm_certificate" "acm_cert" {
  domain_name       = local.subdomain_fqdn
  validation_method = "DNS"

  subject_alternative_names = var.include_wildcard_under_subdomain ? ["*.${local.subdomain_fqdn}"] : []

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${local.subdomain_fqdn}" })
}


# -------------------------------------------------
# Route53 Record Creation For acm validation
# -------------------------------------------------
resource "aws_route53_record" "acm_validation" {
  for_each = {
    for dvo in aws_acm_certificate.acm_cert.domain_validation_options : dvo.domain_name => {
      name  = dvo.resource_record_name
      type  = dvo.resource_record_type
      value = dvo.resource_record_value
    }
  }

  zone_id         = var.host_zone_id
  name            = each.value.name
  type            = each.value.type
  ttl             = 60
  records         = [each.value.value]
  allow_overwrite = true
}


# -------------------------------------------------
# ACM Certificate Validation 
# -------------------------------------------------
resource "aws_acm_certificate_validation" "issued" {
  certificate_arn         = aws_acm_certificate.acm_cert.arn
  validation_record_fqdns = [for record in aws_route53_record.acm_validation : record.fqdn]
}