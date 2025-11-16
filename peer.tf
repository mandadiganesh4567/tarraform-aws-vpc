resource "aws_vpc_peering_connection" "default_vp" {
    count = var.is_peering_required ?  1 : 0
  vpc_id        = aws_vpc.main.id
  peer_vpc_id   = data.aws_vpc.default.id
  auto_accept   = true

  tags = {
    Name = "${local.resource_name}-default"
  }
}
resource "aws_route" "public_peering" {
  count = var.is_peering_required ?  1 : 0
  route_table_id            = aws_route_table.public.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.default_vp[count.index].id
}

resource "aws_route" "private_peering" {
  count = var.is_peering_required ?  1 : 0
  route_table_id            = aws_route_table.private.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.default_vp[count.index].id
}

resource "aws_route" "database_peering" {
  count = var.is_peering_required ?  1 : 0
  route_table_id            = aws_route_table.database.id
  destination_cidr_block    = data.aws_vpc.default.cidr_block
  vpc_peering_connection_id = aws_vpc_peering_connection.default_vp[count.index].id
}


resource "aws_route" "dafault_peering" {
  count = var.is_peering_required ?  1 : 0
  route_table_id            = data.aws_route_table.main.route_table_id
  destination_cidr_block    = var.vpc_cider
  vpc_peering_connection_id = aws_vpc_peering_connection.default_vp[count.index].id
}