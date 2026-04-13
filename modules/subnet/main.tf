# ---------------------------------
# Data Source Availability zone's
# ---------------------------------
data "aws_availability_zones" "available" {
  state = "available"
}

# local 
locals {
  # take first 2 AZs in the region
  azs = slice(data.aws_availability_zones.available.names, 0, 2)

  # map az -> cidr (expect var.pub_subenet_cidrs has 2 CIDRs)
  public_subnets = {
    for i, az in local.azs : az => var.pub_subenet_cidrs[i]
  }
}
# ---------------------------------
# Subnet Creation
# ---------------------------------
resource "aws_subnet" "public" {
  for_each = local.public_subnets

  vpc_id     = var.vpc_id
  cidr_block = each.value

  availability_zone = each.key

  map_public_ip_on_launch = var.bool

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${each.key}-Pub-Subnet" })
}