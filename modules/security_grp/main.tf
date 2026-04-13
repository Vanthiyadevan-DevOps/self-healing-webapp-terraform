# ---------------------------------
# ALB Security Group Creation
# ---------------------------------
resource "aws_security_group" "alb_sg" {
  name        = var.alb_sg_name
  description = var.alb_sg_desc
  vpc_id      = var.vpc_id

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.alb_sg_name}-SG" })
}
# -------------------------------------
# ALB Security Group Inboud Rule 
# -------------------------------------
# allow http ipv4 access
resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv4" {
  security_group_id = aws_security_group.alb_sg.id
  ip_protocol       = var.protocol
  cidr_ipv4         = var.all_traffic
  from_port         = var.http_port
  to_port           = var.http_port
}
# allow http ipv6 access
resource "aws_vpc_security_group_ingress_rule" "allow_http_ipv6" {
  security_group_id = aws_security_group.alb_sg.id
  ip_protocol       = var.protocol
  cidr_ipv6         = var.ipv6
  from_port         = var.http_port
  to_port           = var.http_port
}
# allow https ipv4 access
resource "aws_vpc_security_group_ingress_rule" "allow_https_ipv4" {
  security_group_id = aws_security_group.alb_sg.id
  ip_protocol       = var.protocol
  cidr_ipv4         = var.all_traffic
  from_port         = var.https_port
  to_port           = var.https_port
}
# allow https ipv6 access
resource "aws_vpc_security_group_ingress_rule" "allow_https_ipv6" {
  security_group_id = aws_security_group.alb_sg.id
  ip_protocol       = var.protocol
  cidr_ipv6         = var.ipv6
  from_port         = var.https_port
  to_port           = var.https_port
}
# -------------------------------------
# ALB Security Group Ouboud Rule 
# -------------------------------------
resource "aws_vpc_security_group_egress_rule" "alb_outbound_rule" {
  security_group_id = aws_security_group.alb_sg.id
  ip_protocol       = "-1"
  cidr_ipv4         = var.all_traffic
}



# ---------------------------------
# Instance Security Group Creation
# ---------------------------------
resource "aws_security_group" "instance_sg" {
  name        = var.instance_sg_name
  description = var.instance_sg_desc
  vpc_id      = var.vpc_id

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-${var.instance_sg_name}-SG" })
}

# -------------------------------------
# Instance Security Group Inboud Rule 
# -------------------------------------
# Allow SSH from Organization IP
resource "aws_vpc_security_group_ingress_rule" "ssh_allow" {
  security_group_id = aws_security_group.instance_sg.id
  ip_protocol       = var.protocol
  cidr_ipv4         = var.my_ip
  from_port         = var.ssh_port
  to_port           = var.ssh_port
}

# Allow ALB Access instance application port 80
resource "aws_vpc_security_group_ingress_rule" "allow_alb_form_app_port" {
  security_group_id            = aws_security_group.instance_sg.id
  ip_protocol                  = var.protocol
  from_port                    = var.http_port
  to_port                      = var.http_port
  referenced_security_group_id = aws_security_group.alb_sg.id
}

# -------------------------------------
# Instance Security Group Ouboud Rule 
# -------------------------------------
resource "aws_vpc_security_group_egress_rule" "instance_outboud_rule" {
  security_group_id = aws_security_group.instance_sg.id
  ip_protocol       = "-1"
  cidr_ipv4         = var.all_traffic
}


