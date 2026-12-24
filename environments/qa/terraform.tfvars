aws_region  = "ap-south-1"
environment = "qa"

vpc_cidr = "10.20.0.0/16"

public_subnet_cidrs = [
  "10.20.1.0/24",
  "10.20.2.0/24"
]

private_subnet_cidrs = [
  "10.20.11.0/24",
  "10.20.12.0/24"
]

availability_zones = [
  "ap-south-1a",
  "ap-south-1b"
]

instance_type = "t3.micro"

ami_id = "ami-01545e17d67f713fd"
