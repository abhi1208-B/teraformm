provider "aws" {
  region = "ap-south-1" # Mumbai
}

resource "aws_instance" "web" {
  ami           = "ami-0f58b397bc5c1f2e8" # Amazon Linux 2023 (check latest AMI)
  instance_type = "t2.micro"              # Free Tier eligible

  tags = {
    Name = "Terraform-EC2"
  }
}

output "public_ip" {
  value = aws_instance.web.public_ip
}
