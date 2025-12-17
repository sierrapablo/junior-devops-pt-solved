# Mock resource que simula una EC2
resource "null_resource" "ec2_mock" {
  triggers = {
    name          = var.name
    ami           = var.ami
    instance_type = var.instance_type
  }

  provisioner "local-exec" {
    # interpreter = ["PowerShell", "-Command"] # Para Windows
    interpreter = ["bash", "-c"] # Para bash

    command = "sleep 30"
  }
}


# EC2 module
# module "ec2" {
#   source = "./modules/ec2"
#
#   name          = var.name
#   ami           = var.ami
#   instance_type = var.instance_type
# }
