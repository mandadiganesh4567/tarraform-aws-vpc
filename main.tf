resource "aws_vpc" "main" {
  cidr_block       = var.vpc_cider
  enable_dns_hostnames = var.enable_dns_hostnames
  tags = merge(
    var.common_tag,
    var.vpc_tags,
    {
    Name = local.resource_name
    }
  )
  }

  resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = merge (
    var.common_tag,
    var.igw_tags,
  {
    Name = local.resource_name
  }
  )
}

resource "aws_subnet" "public" {
  count = length(var.public_subnets_cidrs)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.public_subnets_cidrs[count.index]
  availability_zone = local.az_names[count.index]
  map_public_ip_on_launch = true

  tags = merge (
    var.common_tag,
    var.public_cidr_tags,
  {
    Name = "${local.resource_name}-public-${local.az_names[count.index]}"
  }
  )
}

resource "aws_subnet" "private" {
  count = length(var.private_subnets_cidrs)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.private_subnets_cidrs[count.index]
  availability_zone = local.az_names[count.index]

  tags = merge (
    var.common_tag,
    var.private_cidr_tags,
  {
    Name = "${local.resource_name}-private-${local.az_names[count.index]}"
  }
  )
}
resource "aws_subnet" "database" {
  count = length(var.database_subnets_cidrs)
  vpc_id     = aws_vpc.main.id
  cidr_block = var.database_subnets_cidrs[count.index]
  availability_zone = local.az_names[count.index]

  tags = merge (
    var.common_tag,
    var.database_cidr_tags,
  {
    Name = "${local.resource_name}-database-${local.az_names[count.index]}"
  }
  )
}

#db subnet group
resource "aws_db_subnet_group" "Db_subnet" {
  name       =lower(local.resource_name)
  subnet_ids = aws_subnet.database[*].id

  tags = {
    Name = "My DB subnet group"
  }
}
resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public[0].id
  tags = {
    Name = local.resource_name
  }
  depends_on = [aws_nat_gateway.nat]
}
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

tags = {
    Name = "${local.resource_name}-public"
  }
}

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

tags = {
    Name = "${local.resource_name}-private"
  }
}

resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

tags = {
    Name = "${local.resource_name}-database"
  }
}

resource "aws_route" "public_route" {
  route_table_id            = aws_route_table.public.id
  destination_cidr_block    = "0.0.0.0/0"
  gateway_id = aws_internet_gateway.igw.id
}
resource "aws_route" "private_route" {
  route_table_id            = aws_route_table.private.id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.nat.id
}
resource "aws_route" "database_route" {
  route_table_id            = aws_route_table.database.id
  destination_cidr_block    = "0.0.0.0/0"
  nat_gateway_id = aws_nat_gateway.nat.id
}

resource "aws_route_table_association" "public" {
  count = length(var.public_subnets_cidrs)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  count = length(var.private_subnets_cidrs)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "database" {
  count = length(var.database_subnets_cidrs)
  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database.id
}

