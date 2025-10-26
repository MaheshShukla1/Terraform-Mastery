resource "aws_key_pair" "deployer" {
  key_name   = "terraform-key"
  public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQD3..."  # Replace with your public key
}

resource "aws_instance" "example_ec2" {
  ami           = "ami-0abcdef1234567890"  # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  key_name      = aws_key_pair.deployer.key_name

  root_block_device {
    volume_size = 10  # EBS volume
  }

  tags = {
    Name = "Terraform-EC2"
  }
}