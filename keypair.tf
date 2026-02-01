resource "aws_key_pair" "ansible_key" {
  key_name   = "ansible-key"
  public_key = file("/home/rupesh/.ssh/id_rsa.pub")
}

