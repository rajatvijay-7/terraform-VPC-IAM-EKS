
## create Public Subnet ##

resource "aws_subnet" "my-vpc-subnet-pub-1" {
  vpc_id            = aws_vpc.my-vpc.id
  cidr_block        = var.public-cidr-1
  availability_zone = var.az1
  tags = {
    Name = "my-vpc-subnet-public-1" // always use Name = ""    not use name = "" as a tag
  }
}

## create Internet Gateway ##

resource "aws_internet_gateway" "my-igw" {
  vpc_id = aws_vpc.my-vpc.id

  tags = {
    Name = "my-igw"
  }
}


## create Public Route table ##

resource "aws_route_table" "public" {
  vpc_id = aws_vpc.my-vpc.id

  route {                                     // route must be nested block route{} not inline route = {}
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.my-igw.id
  }

  tags = {
   Name = "public-route-table" 
  }
}


## create route table association ##

resource "aws_route_table_association" "pub1-association" {

  route_table_id = aws_route_table.public.id
  subnet_id = aws_subnet.my-vpc-subnet-pub-1.id 
}