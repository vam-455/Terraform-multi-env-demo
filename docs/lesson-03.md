**LESSON 3: TERRAFORM REUSABLE MODULES**
Objective:  Create reusable Terraform modules for:
VPC
Security Group
EC2

Instead of writing the same infrastructure code separately for Dev, QA and Prod, we create modules once and reuse them.

**Step 1: Create VPC Module**

Navigate:
cd ~/terraform-project/Terraform-multi-env-demo/modules/vpc

Create:
nano main.tf

resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
 
  enable_dns_support   = true
  enable_dns_hostnames = true
 
  tags = {
    Name = var.vpc_name
  }
}
 
resource "aws_subnet" "public" {
  vpc_id = aws_vpc.main.id
 
  cidr_block = var.subnet_cidr
 
  map_public_ip_on_launch = true
 
  tags = {
    Name = "${var.vpc_name}-public-subnet"
  }
}
 
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id
 
  tags = {
    Name = "${var.vpc_name}-igw"
  }
}
 
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
 
  route {
    cidr_block = "0.0.0.0/0"
 
    gateway_id = aws_internet_gateway.main.id
  }
 
  tags = {
    Name = "${var.vpc_name}-public-rt"
  }
}
 
resource "aws_route_table_association" "public" {
  subnet_id = aws_subnet.public.id
 
  route_table_id = aws_route_table.public.id
}
**Explanation**

aws_vpc
Creates a Virtual Private Cloud.

aws_subnet
Creates a subnet inside the VPC.

aws_internet_gateway
Provides an internet gateway for the VPC.

aws_route_table
Creates routing rules.

aws_route_table_association
Associates the route table with the subnet.

This is a simple public-subnet lab architecture. Production architectures generally use private subnets for application workloads.

**Step 2: Create VPC Variables**
nano variables.tf


variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}
 
variable "subnet_cidr" {
  description = "CIDR block for subnet"
  type        = string
}
 
variable "vpc_name" {
  description = "Name of VPC"
  type        = string
}

**Step 3: Create VPC Output**s
nano outputs.tf

output "vpc_id" {
  value = aws_vpc.main.id
}
 
output "subnet_id" {
  value = aws_subnet.public.id
}

**Step 4: Create Security Group Module**
Navigate:
cd ../security-group

Create:
nano main.tf

resource "aws_security_group" "main" {
  name_prefix = "${var.sg_name}-"
 
  description = "Security group managed by Terraform"
 
  vpc_id = var.vpc_id
 
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
 
    cidr_blocks = ["0.0.0.0/0"]
  }
 
  tags = {
    Name = var.sg_name
  }
}

This configuration allows outbound traffic but defines no inbound rules.

For a production environment, configure only the specific inbound and outbound traffic required.

modules/security-group/variables.tf

variable "sg_name" {
  type = string
}
 
variable "vpc_id" {
  type = string
}

modules/security-group/outputs.tf

output "security_group_id" {
  value = aws_security_group.main.id
}

**Step 5: Create EC2 Module**

Navigate:
cd ../ec2

modules/ec2/main.tf

resource "aws_instance" "main" {
  ami = var.ami_id
 
  instance_type = var.instance_type
 
  subnet_id = var.subnet_id
 
  vpc_security_group_ids = [
    var.security_group_id
  ]
 
  metadata_options {
    http_tokens = "required"
  }
 
  root_block_device {
    volume_size = 12
    encrypted   = true
  }
 
  tags = {
    Name = var.instance_name
  }
}

modules/ec2/variables.tf

variable "ami_id" {
  type = string
}
 
variable "instance_type" {
  type = string
}
 
variable "subnet_id" {
  type = string
}
 
variable "security_group_id" {
  type = string
}
 
variable "instance_name" {
  type = string
}

modules/ec2/outputs.tf

output "instance_id" {
  value = aws_instance.main.id
}
 
output "public_ip" {
  value = aws_instance.main.public_ip
}

Important:
This EC2 module does not configure an SSH key or inbound SSH access.
For remote management, use an appropriately configured AWS Systems Manager setup or another secure access method.

**Lesson 3: Common Errors**

**Error 1: Missing required argument**
Error: Missing required argument

Example:
The argument "subnet_id" is required

Cause:
The EC2 module expects subnet_id, but the calling module did not supply it.

Solution:
Check the EC2 module's variables.tf.
Pass the required argument:
subnet_id = module.vpc.subnet_id

**Error 2: Unsupported argument**
Error: Unsupported argument

Cause:
The module call contains an input that is not declared in the child module.

Solution:
Compare the argument names with the module's variables.tf.

**Error 3: Invalid AMI ID**
InvalidAMIID.NotFound

Cause:
The AMI does not exist in the selected AWS Region or is inaccessible.

Solution:
Select a valid AMI for the Region.

**Interview Question**
Q: Why do we use reusable Terraform modules?

Answer:
"Terraform modules help us reuse infrastructure configurations across multiple environments. We define common resources such as VPC, EC2 and Security Groups once and pass environment-specific values through variables. This reduces code duplication and improves consistency."
