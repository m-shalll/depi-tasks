provider "aws" {
  region = "us-east-1"
  s3_use_path_style = true

  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true
  skip_region_validation      = true
}

resource "aws_instance" "my_instance" {
  ami           = "ami-00f43ee0e98d52529"
  instance_type = "t3.micro"

  subnet_id         = aws_subnet.subnet_1.id
  availability_zone = aws_subnet.subnet_1.availability_zone

  depends_on = [
    aws_subnet.subnet_1,
    aws_subnet.subnet_2
  ]

  tags = {
    Name = "terraform-ec2"
  }
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.my_instance.private_ip
}