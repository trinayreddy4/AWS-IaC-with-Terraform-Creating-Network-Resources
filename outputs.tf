
output "vpc_id" {
  value = aws_vpc.cmtr_meqw5pg3_01_vpc.id
}

output "public_subnet_a_id" {
  value = aws_subnet.public_a.id
}

output "public_subnet_b_id" {
  value = aws_subnet.public_b.id
}

output "public_subnet_c_id" {
  value = aws_subnet.public_c.id
}

output "internet_gateway_id" {
  value = aws_internet_gateway.cmtr_meqw5pg3_01_igw.id
}