resource "aws_instance" "ec2" {
  ami           = var.ami
  instance_type = var.instance_type

  tags = {
    Name = var.name
  }

  lifecycle {
    create_before_destroy = true
    ignore_changes        = [ami, instance_type]
  }

  timeouts {
    create = "1m"
  }
}
