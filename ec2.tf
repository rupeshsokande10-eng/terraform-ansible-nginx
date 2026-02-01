resource "aws_instance" "ansible_ec2" {
  count         = 2
  ami           = "ami-0f5ee92e2d63afc18"   # Ubuntu 22.04 (ap-south-1)
  instance_type = "t3.micro"
  key_name      = aws_key_pair.ansible_key.key_name

  tags = {
    Name = "Ansible-EC2-${count.index + 1}"
  }
}
