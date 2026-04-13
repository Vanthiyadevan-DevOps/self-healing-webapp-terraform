# -------------------------------------
# Public Subnet Route Table Creation
# -------------------------------------
resource "aws_route_table" "pub_rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block = var.all_traffic
    gateway_id = var.gateway_id
  }

  tags = merge(var.tags, { Name = "${var.project}-${var.environment}-${var.region}-Pub-RT" })
}

resource "aws_route_table_association" "assoc" {
  for_each       = var.subnet_ids
  subnet_id      = each.value
  route_table_id = aws_route_table.pub_rt.id
}