# -------------------------------------
# Route53 Host Zone Creation
# -------------------------------------
resource "aws_route53_zone" "domain" {
  name = var.zone_name

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.zone_name}" })
}

# -------------------------------------
# Route53 ALB Record Creation
# -------------------------------------
resource "aws_route53_record" "app_apex_to_alb" {
  zone_id = aws_route53_zone.domain.zone_id
  name    = var.subdomain_fqdn

  type = "A"

  alias {
    zone_id                = var.alb_zone_id
    name                   = var.alb_dns_address
    evaluate_target_health = true
  }
}