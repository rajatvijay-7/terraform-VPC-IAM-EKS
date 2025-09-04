
## Create Private Subnets ##

resource "aws_subnet" "my-vpc-subnet-priv-1" {
  vpc_id            = aws_vpc.my-vpc.id
  cidr_block        = var.private-cidr-1
  availability_zone = var.az1
  tags = {
    Name = "my-vpc-subnet-private-1"
  }
}

resource "aws_subnet" "my-vpc-subnet-priv-2" {
  vpc_id            = aws_vpc.my-vpc.id
  cidr_block        = var.private-cidr-2
  availability_zone = var.az2
  tags = {
    Name = "my-vpc-subnet-private-2"
  }
}



## Create Private Route table ##

resource "aws_route_table" "private" {
  vpc_id = aws_vpc.my-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_nat_gateway.my-nat-gw.id           // add a route for the NAT gw (must be add in the private)
    
  }

  tags = {
   Name = "private-route-table" 
  }
}


## Create route table association ##

resource "aws_route_table_association" "priv1-association" {

  route_table_id = aws_route_table.private.id
  subnet_id = aws_subnet.my-vpc-subnet-priv-1.id
}

resource "aws_route_table_association" "priv2-association" {

  route_table_id = aws_route_table.private.id
  subnet_id = aws_subnet.my-vpc-subnet-priv-2.id
}
