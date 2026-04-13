# -----------------------------------------
# Application Load Balancer(ALB) Creation
# -----------------------------------------
resource "aws_lb" "alb" {
  name               = "${var.project}-${var.environment}-${var.region}-${var.alb_name}"
  internal           = false
  load_balancer_type = var.lb_type
  security_groups    = [var.alb_security_grp_ids]
  subnets            = var.subnet_ids

  access_logs {
    bucket  = var.alb_access_log_bucket
    prefix  = "alb/self-healing-dev"
    enabled = true
  }

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.alb_name}" })
}

# -----------------------------------------
# HTTP 80 Listener Creation
# -----------------------------------------
# listener for http and port 80 
resource "aws_lb_listener" "http_80_redirection" {
  load_balancer_arn = aws_lb.alb.arn
  port              = var.http_port
  protocol          = "HTTP"


  default_action {
    type = "redirect"

    redirect {
      port        = var.https_port
      protocol    = var.https_protocol
      status_code = var.https_status_code
    }
  }

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.http_listener_name}-Listener" })
}

# -----------------------------------------
# HTTPS 443 Listener Creation
# -----------------------------------------
# listener for https and port 443
resource "aws_lb_listener" "https_443" {
  load_balancer_arn = aws_lb.alb.arn
  port              = var.https_port
  protocol          = var.https_protocol
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = var.acm_cert_arn

  default_action {
    type             = "forward"
    target_group_arn = var.tg_arn
  }

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.https_listener_name}-Listener" })
}


