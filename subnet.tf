resource "aws_subnet" "subpub" {
  vpc_id                  = aws_vpc.myvpc.id
  cidr_block              = var.spub_cidr
  map_public_ip_on_launch = true
  availability_zone       = var.a_zone

  tags = {
    Name = "${var.project_name}--subpub"
  }
}

resource "aws_subnet" "subpriv" {
  vpc_id     = aws_vpc.myvpc.id
  cidr_block = var.spriv_cidr

  availability_zone = var.a_zone

  tags = {
    Name = "${var.project_name}--subpriv"
  }
}