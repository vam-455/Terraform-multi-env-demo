**LESSON 4: MULTIPLE ENVIRONMENTS**

Objective:  Create separate Dev, QA and Prod Terraform configurations using reusable modules.

**Step 1: Configure Dev Environment**

Navigate:
cd ~/terraform-project/Terraform-multi-env-demo/environments/dev

Create:
nano main.tf
environments/dev/main.tf

terraform {
  required_version = ">= 1.10.0"
 
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
 
provider "aws" {
  region = var.aws_region
 
  default_tags {
    tags = {
      Environment = var.environment
      Project     = "terraform-multi-env-demo"
    }
  }
}
 
module "vpc" {
  source = "../../modules/vpc"
 
  vpc_name = "${var.environment}-vpc"
 
  vpc_cidr = var.vpc_cidr
 
  subnet_cidr = var.subnet_cidr
}
 
module "security_group" {
  source = "../../modules/security-group"
 
  sg_name = "${var.environment}-sg"
 
  vpc_id = module.vpc.vpc_id
}
 
module "ec2" {
  source = "../../modules/ec2"
 
  ami_id = var.ami_id
 
  instance_type = var.instance_type
 
  subnet_id = module.vpc.subnet_id
 
  security_group_id = module.security_group.security_group_id
 
  instance_name = "${var.environment}-ec2"
}

environments/dev/variables.tf

variable "aws_region" {
  type = string
}
 
variable "environment" {
  type = string
}
 
variable "vpc_cidr" {
  type = string
}
 
variable "subnet_cidr" {
  type = string
}
 
variable "ami_id" {
  type = string
}
 
variable "instance_type" {
  type = string
}

environments/dev/outputs.tf

output "vpc_id" {
  value = module.vpc.vpc_id
}
 
output "subnet_id" {
  value = module.vpc.subnet_id
}
 
output "security_group_id" {
  value = module.security_group.security_group_id
}
 
output "instance_id" {
  value = module.ec2.instance_id
}
 
output "public_ip" {
  value = module.ec2.public_ip
}

environments/dev/terraform.tfvars

aws_region = "ap-south-1"
 
environment = "dev"
 
vpc_cidr = "10.10.0.0/16"
 
subnet_cidr = "10.10.1.0/24"
 
ami_id = "REPLACE_WITH_VALID_AMI_ID"
 
instance_type = "t3.micro"

Replace the AMI placeholder with an actual AMI ID valid in your selected AWS Region.

**Step 2: Configure QA and Prod**

Reuse the same root configuration structure.

For QA:
cd ../qa

Create corresponding main.tf, variables.tf and outputs.tf files using the Dev configuration.

Use QA-specific values for terraform.tfvars:

aws_region = "ap-south-1"
 
environment = "qa"
 
vpc_cidr = "10.20.0.0/16"
 
subnet_cidr = "10.20.1.0/24"
 
ami_id = "REPLACE_WITH_VALID_AMI_ID"
 
instance_type = "t3.micro"

For Prod:

cd ../prod

Use terraform.tfvars:

aws_region = "ap-south-1"
 
environment = "prod"
 
vpc_cidr = "10.30.0.0/16"
 
subnet_cidr = "10.30.1.0/24"
 
ami_id = "REPLACE_WITH_VALID_AMI_ID"
 
instance_type = "t3.micro"

The instance types are lab examples, not production sizing recommendations.

**Step 3: Validate All Environments**

From the project root:

for env in dev qa prod
do
  echo "Validating $env"
 
  (
    cd environments/$env || exit 1
 
    terraform init -backend=false
 
    terraform validate
  ) || exit 1
done

-backend=false allows initial configuration validation without initializing the remote backend. It does not verify backend access.

**Lesson 4: Common Errors**

**Error 1: No value for required variable**

Cause: A required variable has no assigned value.

Solution: Verify the environment's .tfvars file or the -var-file argument.

**Error 2: Wrong resources in an environment**

Cause: Incorrect working directory, backend key, AWS account or variables.

Solution:
pwd
aws sts get-caller-identity
terraform state list

**Interview Question**

Q: How do you manage multiple environments using Terraform?

Answer:
"We maintain separate Terraform root configurations for Dev, QA and Prod. All environments reuse the same infrastructure modules but have different variables and separate Terraform state files. This helps maintain consistency while keeping environment resources independently managed."
