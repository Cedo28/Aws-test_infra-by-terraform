resource "aws_nat_gateway" "mynat" {
  allocation_id = aws_eip.feip.id
  subnet_id     = aws_subnet.subpub.id

  tags = {
    Name = "${var.project_name}--mynat"
  }

  # To ensure proper ordering, it is recommended to add an explicit dependency
  # on the Internet Gateway for the VPC.
  depends_on = [aws_internet_gateway.myigw]
}

resource "aws_eip" "feip" {
  domain = "vpc"
}

#DEFINITION DE LA ROUTE PAR LA TABLE DE ROUTAGE
resource "aws_route_table" "secrout" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.mynat.id
  }

  tags = {
    Name = "${var.project_name}--secrout"
  }
}

resource "aws_route_table_association" "secassociation" {
  subnet_id      = aws_subnet.subpriv.id
  route_table_id = aws_route_table.secrout.id
}