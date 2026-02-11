resource "aws_security_group" "import_sg" {
  name        = "import_sg"
  description = "security for server A instance"
  vpc_id      = aws_vpc.import_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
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

resource "aws_security_group" "import_sg_2" {
  name        = "import_sg_2"
  description = "Managed by Terraform"
  vpc_id      = "vpc-03a91b724d8654393"

  tags = {
    Name = "import_sg_2"
  }
}