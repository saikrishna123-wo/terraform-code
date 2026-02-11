resource "aws_instance" "server_a" {
  ami           = "ami-0ff5003538b60d5ec"
  instance_type = "t3.micro"
  vpc_security_group_ids  = ["sg-02663f638e2044f50"]
  subnet_id = "subnet-022206ad54a5cbea9"
  associate_public_ip_address = true

  tags = {
    Name = "server A"
  }
}
