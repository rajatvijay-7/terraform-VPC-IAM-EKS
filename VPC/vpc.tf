## create VPC ##

resource "aws_vpc" "my-vpc" {
  cidr_block       = var.aws-vpc-cidr
  instance_tenancy = "default"

  tags = {
    Name = "my-vpc"
  }
}


