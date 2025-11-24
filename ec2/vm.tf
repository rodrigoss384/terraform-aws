resource "aws_key_pair" "terraform-key" {
    key_name = "aws-key-terraform"
    public_key = file("./aws-key-terraform.pub")
}

resource "aws_instance" "vm-terraform" {
  ami           = "ami-0c02fb55956c7d316" #Amazon Linux 2 AMI (HVM), SSD Volume Type - us-east-2
  instance_type = "t2.micro"
  subnet_id     = data.terraform_remote_state.vpc.subnet_id
  vpc_security_group_ids = [data.terraform_remote_state.vpc.security_group_id]
  key_name      = aws_key_pair.terraform-key.key_name
  associate_public_ip_address = true

  tags = {
    Name = "vm-terraform"
  }
}