# AWS Multi-Environment Infrastructure Using Terraform Modules

## Project Overview

This project demonstrates the provisioning and management of
multi-environment AWS infrastructure using Terraform and
reusable Terraform modules.

The infrastructure is organized into three environments:

- Development (Dev)
- Staging
- Production (Prod)

Terraform modules are used to maintain reusable infrastructure
components while allowing environment-specific configurations.

## Technologies Used

- Amazon Web Services (AWS)
- Terraform
- Terraform Modules
- AWS CLI
- Git
- GitHub
- Linux (Ubuntu)

## Project Objectives

- Automate AWS infrastructure provisioning using Terraform.
- Create reusable Terraform modules.
- Maintain separate infrastructure for each environment.
- Reduce code duplication.
- Ensure consistent infrastructure deployments.
- Manage environment-specific configurations.
- Maintain separate Terraform state for each environment.
- Follow Infrastructure as Code (IaC) best practices.

## Project Architecture

The project follows a modular infrastructure architecture.

Each environment uses reusable Terraform modules to provision
AWS resources.

Example infrastructure components:

- VPC
- Public and Private Subnets
- Route Tables
- Internet Gateway
- Security Groups
- EC2 Instances
- S3 Buckets

Actual resources depend on the modules implemented in the project.

## Project Directory Structure

terraform-multi-env/
|
|-- modules/
|   |
|   |-- vpc/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- outputs.tf
|   |
|   |-- ec2/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- outputs.tf
|   |
|   |-- security-group/
|       |-- main.tf
|       |-- variables.tf
|       |-- outputs.tf
|
|-- environments/
|   |
|   |-- dev/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- terraform.tfvars
|   |   |-- backend.tf
|   |   |-- outputs.tf
|   |
|   |-- staging/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- terraform.tfvars
|   |   |-- backend.tf
|   |   |-- outputs.tf
|   |
|   |-- prod/
|       |-- main.tf
|       |-- variables.tf
|       |-- terraform.tfvars
|       |-- backend.tf
|       |-- outputs.tf
|
|-- .gitignore
|-- README.md

Note:
Actual terraform.tfvars files should be excluded from Git
when they contain sensitive or environment-specific values.

## Terraform Modules

Terraform modules are reusable collections of Terraform
configuration files.

Modules help create standardized infrastructure across
multiple environments without duplicating code.

### VPC Module

Responsible for provisioning networking resources.

Examples:

- VPC
- Subnets
- Route Tables
- Internet Gateway

### EC2 Module

Responsible for provisioning EC2 instances.

Examples:

- EC2 Instance
- Instance Type
- AMI Configuration
- IAM Instance Profile
- Tags

### Security Group Module

Responsible for creating security groups and defining
inbound and outbound traffic rules.

## Environment Configuration

Each environment maintains its own Terraform root module.

The same reusable modules are called with different
environment-specific input values.

### Development Environment

Purpose:

- Application development
- Infrastructure testing
- Experimentation

Example configuration:

    environment   = "dev"
    instance_type = "t3.micro"

### Staging Environment

Purpose:

- Integration testing
- Pre-production validation
- Release testing

Example configuration:

    environment   = "staging"
    instance_type = "t3.small"

### Production Environment

Purpose:

- Hosting production workloads
- Maintaining reliable infrastructure
- Supporting application availability

Example configuration:

    environment   = "prod"
    instance_type = "t3.medium"

Note:
Instance types are illustrative. Actual sizing depends on
application requirements, availability, and AWS costs.

## Example Module Implementation

The following example demonstrates how an EC2 module
can be called from an environment configuration.

File: environments/dev/main.tf

    module "ec2" {
      source = "../../modules/ec2"

      environment   = "dev"
      instance_type = "t3.micro"
      ami_id        = var.ami_id
      subnet_id     = module.vpc.public_subnet_id
    }

The EC2 module receives input values from the environment
configuration and provisions the required resources.

The module.vpc.public_subnet_id output must be defined
by the VPC module.

## Prerequisites

Before deploying infrastructure, ensure the following
requirements are met:

1. AWS account
2. Terraform installed
3. AWS CLI installed
4. Appropriate AWS IAM permissions
5. Git installed
6. AWS authentication configured

Verify installed tools:

    terraform version

    aws --version

    git --version

Verify AWS authentication:

    aws sts get-caller-identity

## Infrastructure Deployment

### Step 1: Clone the Repository

    git clone <repository-url>

    cd terraform-multi-env

### Step 2: Navigate to the Required Environment

For Development:

    cd environments/dev

For Staging:

    cd environments/staging

For Production:

    cd environments/prod

### Step 3: Initialize Terraform

    terraform init

This command:

- Initializes the Terraform working directory.
- Downloads required providers.
- Initializes Terraform modules.
- Configures the Terraform backend.


