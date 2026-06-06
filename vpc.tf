resource "aws_vpc" "cmtr_meqw5pg3_01_vpc" {
  cidr_block = var.main_vpc_cidr_block

  tags = {
    Name = "cmtr-meqw5pg3-01-vpc"
  }
}

resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.cmtr_meqw5pg3_01_vpc.id
  availability_zone = "eu-west-1a"
  cidr_block        = "10.10.1.0/24"

  map_public_ip_on_launch = true

  tags = {
    Name = "cmtr-meqw5pg3-01-subnet-public-a"
  }
}

resource "aws_subnet" "public_b" {
  vpc_id            = aws_vpc.cmtr_meqw5pg3_01_vpc.id
  availability_zone = "eu-west-1b"
  cidr_block        = "10.10.3.0/24"

  map_public_ip_on_launch = true

  tags = {
    Name = "cmtr-meqw5pg3-01-subnet-public-b"
  }
}

resource "aws_subnet" "public_c" {
  vpc_id            = aws_vpc.cmtr_meqw5pg3_01_vpc.id
  availability_zone = "eu-west-1c"
  cidr_block        = "10.10.5.0/24"

  map_public_ip_on_launch = true

  tags = {
    Name = "cmtr-meqw5pg3-01-subnet-public-c"
  }
}

resource "aws_internet_gateway" "cmtr_meqw5pg3_01_igw" {
  vpc_id = aws_vpc.cmtr_meqw5pg3_01_vpc.id

  tags = {
    Name = "cmtr-meqw5pg3-01-igw"
  }
}

resource "aws_route_table" "cmtr_meqw5pg3_01_rt" {
  vpc_id = aws_vpc.cmtr_meqw5pg3_01_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.cmtr_meqw5pg3_01_igw.id
  }

  tags = {
    Name = "cmtr-meqw5pg3-01-rt"
  }
}

resource "aws_route_table_association" "public_a" {
  subnet_id      = aws_subnet.public_a.id
  route_table_id = aws_route_table.cmtr_meqw5pg3_01_rt.id
}

resource "aws_route_table_association" "public_b" {
  subnet_id      = aws_subnet.public_b.id
  route_table_id = aws_route_table.cmtr_meqw5pg3_01_rt.id
}

resource "aws_route_table_association" "public_c" {
  subnet_id      = aws_subnet.public_c.id
  route_table_id = aws_route_table.cmtr_meqw5pg3_01_rt.id
}