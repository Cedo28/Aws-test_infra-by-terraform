resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "${var.project_name}--myigw"
  }
}

#DEFINITION DE LA ROUTE PAR LA TABLE DE ROUTAGE
resource "aws_route_table" "firstrout" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }

  tags = {
    Name = "${var.project_name}--firstrout"
  }
}

resource "aws_route_table_association" "firstassociation" {
  subnet_id      = aws_subnet.subpub.id
  route_table_id = aws_route_table.firstrout.id
}