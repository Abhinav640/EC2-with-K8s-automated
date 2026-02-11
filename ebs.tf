resource "aws_ebs_volume" "kind_ebs" {
  availability_zone = "us-east-1a"
  size              = 5

  tags = {
    Name = "Kind K8s"
  }
}

resource "aws_volume_attachment" "ebs_kind_attach" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.kind_ebs.id
  instance_id = aws_instance.kind_instance.id
}