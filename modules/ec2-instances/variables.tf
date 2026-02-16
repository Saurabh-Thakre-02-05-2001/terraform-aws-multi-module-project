variable "instance_ami" {
description = "The AMI ID for instances"
type = string
}

variable "instance_type" {
description = "The instance type for intances"
type = string
}

variable "instance_subnet" {
description = "The subnet ID for the instances"
type = string
}

variable "instance_tags" {
description = "The tag name for the instances"
type = string
}
