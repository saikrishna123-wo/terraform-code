provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "ec2_example" {

  ami = "ami-0ff5003538b60d5ec"
  instance_type = "t2.micro"
  count = 1

  tags = {
        Name = "terraform EC2"
  }
}

#resource "aws_iam_user" "example" {
 # count = length(var.user_names)
  #name = var.user_names[count.index]
#}

#variable "user_names" {
 # description = "iam usernames"
 # type = list(string)
 # default = ["user1","user2","user3"]

#}

resource "aws_iam_user" "example" {
 for_each = var.user_names
 name = each.value
}

variable "user_names" {
  description = "Iam usernames"
  type = set(string)
  default = ["user1","user2","user3"]
}