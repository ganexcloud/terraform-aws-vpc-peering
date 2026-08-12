data "aws_route_tables" "accepter" {
  vpc_id = var.accepter_vpc_id
}
