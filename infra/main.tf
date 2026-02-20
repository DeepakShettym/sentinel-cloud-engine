provider "aws" {
  region = "ap-south-1"
}

resource "aws_security_group" "sentinel_sg" {
  name        = "sentinel-sg-final"
  description = "Allow SSH and Sentinel Engine Traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "sentinel_node" {
  ami           = "ami-0dee22c13ea7a9a67"
  instance_type = "t3.micro"
  key_name      = "sentinel-key" 
  vpc_security_group_ids = [aws_security_group.sentinel_sg.id]

  tags = {
    Name = "Sentinel-Server-Final"
  }
}

output "public_ip" {
  value = aws_instance.sentinel_node.public_ip
}
