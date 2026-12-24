aws_region  = "ap-south-1"
environment = "prod"

vpc_cidr = "10.30.0.0/16"

public_subnet_cidrs = [
  "10.30.1.0/24",
  "10.30.2.0/24"
]

private_subnet_cidrs = [
  "10.30.11.0/24",
  "10.30.12.0/24"
]

availability_zones = [
  "ap-south-1a",
  "ap-south-1b"
]

instance_type = "t3.micro"

ami_id = "ami-01545e17d67f713fd"
