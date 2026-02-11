resource "aws_instance" "terraform_ec2" {
  ami           = "ami-0317b0f0a0144b137" # Amazon Linux 2 (ap-south-1)
  for_each = toset(["dev","qa","prod"])
  instance_type = "t2.micro"

  tags = {
    Name = each.key
  }
}