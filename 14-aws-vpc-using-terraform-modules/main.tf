resource "aws_vpc" "main" {
  cidr_block       = "10.0.0.0/16"
  instance_tenancy = "default"

  tags = merge(
    local.common_tags,
    var.vpc_tags,
    {
      Name = "${var.project_name}-${var.environment}-vpc}"
    }
  )
}


resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    var.igw_tags,
    {
      Name = "${var.project_name}-${var.environment}-igw"
    }
  )
}

resource "aws_subnet" "public" {
  count                   = length(var.subnet_cidr_public)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidr_public[count.index]
  map_public_ip_on_launch = true
  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = merge(
    local.common_tags,
    var.subnet_tags_public,
    {
      Name = "${var.project_name}-${var.environment}-public-subnet-${split("-", local.azs_names[count.index])[2]}"
    }
  )
}



resource "aws_subnet" "private" {
  count                   = length(var.subnet_cidr_private)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidr_private[count.index]

  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = merge(
    local.common_tags,
    var.subnet_tags_private,
    {
      Name = "${var.project_name}-${var.environment}-private-subnet-${split("-", local.azs_names[count.index])[2]}"
    }
  )
}


resource "aws_subnet" "database" {
  count                   = length(var.subnet_cidr_database)
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidr_database[count.index]

  availability_zone       = data.aws_availability_zones.available.names[count.index]

  tags = merge(
    local.common_tags,
    var.subnet_tags_database,
    {
      Name = "${var.project_name}-${var.environment}-database-subnet-${split("-", local.azs_names[count.index])[2]}"
    }
  )
}


resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    var.route_table_tags_public,
    {
      Name = "${var.project_name}-${var.environment}-public-rt"
    }
  )
}


resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    var.route_table_tags_private,
    {
      Name = "${var.project_name}-${var.environment}-private-rt"
    }
  )
}


resource "aws_route_table" "database" {
  vpc_id = aws_vpc.main.id

  tags = merge(
    local.common_tags,
    var.route_table_tags_database,
    {
      Name = "${var.project_name}-${var.environment}-database-rt"
    }
  )
}


resource "aws_route_table_association" "public" {
  count          = length(var.subnet_cidr_public)
  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
  count          = length(var.subnet_cidr_private)
  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private.id
}

resource "aws_route_table_association" "database" {
  count          = length(var.subnet_cidr_database)
  subnet_id      = aws_subnet.database[count.index].id
  route_table_id = aws_route_table.database.id
}

resource "aws_eip" "nat" {
  domain = "vpc"

  tags =merge(
    local.common_tags,
    var.eip_tags,
    {
      Name = "${var.project_name}-${var.environment}-nat-eip"
    }
  )
}

resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public[0].id

  tags = merge(
    local.common_tags,
    var.nat_gateway_tags,
    {
      Name = "${var.project_name}-${var.environment}-nat-gateway"
    }
  )

  depends_on = [aws_internet_gateway.igw]
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_route" "private_nat_access" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main.id
}

resource "aws_route" "database_nat_access" {
  route_table_id         = aws_route_table.database.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main.id
}