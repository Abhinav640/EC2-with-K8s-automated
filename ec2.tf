resource "aws_instance" "kind_instance" {
  ami           = data.aws_ami.kind_ubuntu.id
  instance_type = "t2.medium"
  key_name = data.aws_key_pair.my_key.key_name
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  availability_zone = aws_ebs_volume.kind_ebs.availability_zone
  user_data = file("kind.sh")

  root_block_device {
    volume_size = "8"
    volume_type = "gp3"
  }

  tags = {
    Name = "Test"
  }
}

output "public_add" {
  value = aws_instance.kind_instance.public_ip
}

output "ssh_command" {
  value = "ssh -i ${data.aws_key_pair.my_key.key_name}.pem ubuntu@${aws_instance.kind_instance.public_ip}"
}