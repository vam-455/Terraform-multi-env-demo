#VPC Module
module "vpc" {
  source = "../../modules/vpc"

  environment          = var.environment
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  availability_zones   = var.availability_zones
}


# securitygrp module

module "security_group" {
  source = "../../modules/security-group"

  environment = var.environment
  sg_name     = "web-sg"
  description = "Security group for web server"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = [
    {
      description = "HTTP access"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  egress_rules = [
    {
      description = "Allow outbound traffic"
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

#ec2 module

module "ec2" {
  source = "../../modules/ec2"

  instance_name      = "prod-ec2"
  environment        = var.environment
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_ids         = module.vpc.public_subnet_ids
  security_group_ids = [module.security_group.security_group_id]
}
