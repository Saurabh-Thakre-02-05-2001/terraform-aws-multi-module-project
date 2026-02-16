variable "bucket_name" {
description = "The name of S3 bucket"
type = string
}

variable "acl" {
description = "The acl name of bucket"
type = string
default = "private"
}
