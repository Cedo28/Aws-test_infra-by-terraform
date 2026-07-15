resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc_cidr

  enable_dns_support                   = true
  enable_network_address_usage_metrics = true

  tags = {
    Name = "${var.project_name}--myvpc"
  }
}