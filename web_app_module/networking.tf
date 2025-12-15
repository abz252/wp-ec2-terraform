data "aws_vpc" "default_vpc" {
    default = true
}

data "aws_subnets" "default_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default_vpc.id]
  }
}

resource "aws_security_group" "default_security_group" {
  vpc_id  = data.aws_vpc.default_vpc.id

  
  ingress {
    protocol  = "tcp"
    from_port = 80
    to_port   = 80
    cidr_blocks = ["0.0.0.0/0"]# Allows HTTP traffic  from anywhere
  }
  
  ingress {
    protocol  = "tcp"
    from_port = 22
    to_port   = 22            # Allows SSH traffic from anywhere
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0            #Allows all outbound traffic
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}



