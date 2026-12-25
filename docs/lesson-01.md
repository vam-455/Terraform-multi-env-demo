**LESSON 1: AWS PREREQUISITES AND WORKSTATION SETUP**

Objective:

Prepare an Ubuntu EC2 instance for Terraform development.
This will be our Workstation EC2.

**Step 1: Create an AWS Account**
Open the AWS Management Console.
Sign in to your AWS account.
Select the AWS Region where you want to deploy resources.
Enable MFA on the root account.
Configure AWS billing alerts or budgets.
Avoid using root credentials for daily operations.

For this project, we will use the example Region: ap-south-1
This represents Asia Pacific (Mumbai).
You can use another Region, but all Region-dependent configurations must be updated.

**Step 2: Launch Workstation EC2**
Navigate to:

AWS Console
    |
    v
EC2
    |
    v
Instances
    |
    v
Launch Instances

configure:

Name: terraform-workstation

AMI: Ubuntu Server 24.04

Instance Type: t3.small

Storage: 20 GB gp3

Security Group:
SSH 22 - Your IP only

A suitable IAM instance role is recommended instead of storing AWS access keys. Launch the instance.
