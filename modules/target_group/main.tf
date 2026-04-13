# ---------------------------------
# Target Group Creation
# ---------------------------------
resource "aws_lb_target_group" "lb_tg" {
  name        = "${var.project}-${var.environment}-${var.region}-${var.tg_name}"
  target_type = lower(var.target_type)
  protocol    = upper(var.protocol)
  port        = var.http_port
  vpc_id      = var.vpc_id

  protocol_version = "HTTP1"

  health_check {
    enabled             = true
    protocol            = upper(var.protocol)
    path                = var.health_check_path
    matcher             = var.health_check_matcher
    timeout             = var.health_check_timeout
    interval            = var.health_check_interval
    healthy_threshold   = var.healthy_threshold
    unhealthy_threshold = var.unhealthy_threshold
  }

  stickiness {
    type = "lb_cookie"
  }

  deregistration_delay = var.deregistration_delay


  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-TG-Grp" })
}