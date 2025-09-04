## Create Elastic IP ##

resource "aws_eip" "elastic_ip" {
  domain = "vpc"

  tags = {
    Name = "my-eip-1"
  }
}

## Create NAT Gateway ##

resource "aws_nat_gateway" "my-nat-gw" {

  subnet_id = aws_subnet.my-vpc-subnet-pub-1.id
  connectivity_type = "public"
  allocation_id = aws_eip.elastic_ip.id

}

