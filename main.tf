provider "aws" {
  region = "ap-south-1"
}

module "dev_instance" {
  source        = "./module/ec2"
  ami_id        = "ami-0317b0f0a0144b137"
  instance_type = "t2.micro"
  instance_name = "Dev-Server"
}

module "prod_instance" {
  source        = "./module/ec2"
  ami_id        = "ami-06bf291068cdd3674"
  instance_type = "t3.micro"
  instance_name = "Prod-Server"
}
