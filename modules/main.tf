provider "aws" {
region = "ap-south-1"
}

# Create VPC
module "vpc" {
source = "./vpc"
cidr_block = "192.168.0.0/16"
vpc_name = "MyVPC"
}

# create ec2 instance inside the vpc
module "ec2-instances" {
source = "./ec2-instances"
instance_ami = "ami-0317b0f0a0144b137"
instance_type = "t2.micro"
instance_subnet = module.vpc.vpc_id
instance_tags = "Webserver-1"
}

# Create s3 bucket
module "s3-bucket" {
source = "./s3-buckets"
bucket_name = "terraform-s3-bucket-101"
acl = "private"
}

output "ec2_public_ip" {
value = module.ec2-instances.instance_public_ip
}

output "s3_bucket_arn" {
value = module.s3-bucket.bucket_arn
}

