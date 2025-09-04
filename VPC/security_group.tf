## Create Security Groups ##

resource "aws_security_group" "my-sg-1" {
    vpc_id = aws_vpc.my-vpc.id

  tags = {
    Name = "my-sg-1"
  }

  ingress {
    description = "Ingress rule for SSH"
    from_port =22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    
  }
  ingress {
    description = "Ingress rule for HTTP"
    from_port =80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    
  }

  egress {
    description = "Egress rule for all traffic"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}