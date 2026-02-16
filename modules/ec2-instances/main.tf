resource "aws_instance" "my_instance" {
ami = var.instance_ami
instance_type = var.instance_type
subnet_id = var.instance_subnet
tags = {
Name = var.instance_tags
}
}
