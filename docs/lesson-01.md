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
Security Group: SSH 22 - Your IP only
A suitable IAM instance role is recommended instead of storing AWS access keys. Launch the instance.

**Step 3: Connect to Workstation EC2**
Using SSH:
ssh -i workstation-key.pem ubuntu@WORKSTATION_PUBLIC_IP  Or  use EC2 Instance Connect or AWS Systems Manager Session Manager if configured.

Verify:
whoami

Expected:
ubuntu

Check OS:
cat /etc/os-release

Check memory:
free -h

Check disk:
df -h

**Step 4: Install Required Packages**
sudo apt update
sudo apt install -y \
  git \
  curl \
  wget \
  unzip \
  gnupg \
  lsb-release \
  ca-certificates

**Step 5: Install Terraform**

Add HashiCorp's repository signing key:
wget -O- https://apt.releases.hashicorp.com/gpg \
  | gpg --dearmor \
  | sudo tee /usr/share/keyrings/hashicorp-archive-keyring.gpg > /dev/null

Add repository:
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
  | sudo tee /etc/apt/sources.list.d/hashicorp.list

Install Terraform:
sudo apt update
sudo apt install terraform -y

Verify:
terraform version

**Step 6: Install AWS CLI v2**

For an x86_64 EC2 instance:
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
  -o "awscliv2.zip"

Extract:
unzip awscliv2.zip

Install:
sudo ./aws/install

Verify:
aws --version

For ARM64 instances, use the AWS CLI ARM64 installer instead.

**Step 7: Install Git**
sudo apt install git -y

Verify:
git --version

Configure Git:
git config --global user.name "YOUR_NAME"
git config --global user.email "YOUR_EMAIL"

**Step 8: Verify AWS Authentication**

Execute:
aws sts get-caller-identity

Example Output:
{
  "UserId": "EXAMPLE",
  "Account": "123456789012",
  "Arn": "arn:aws:sts::123456789012:assumed-role/TerraformWorkstationRole/example"
}

**Lesson 1: Common Errors and Troubleshooting**

**Error 1: Terraform command not found**
terraform: command not found

Possible cause:
Terraform installation failed.
Terraform executable is not in PATH.

Check:
which terraform
echo $PATH

Solution:
Verify installation and ensure the Terraform executable directory is included in PATH.

**Error 2: Unable to locate AWS credentials**
Unable to locate credentials

Possible cause:
EC2 IAM role not attached.
Credentials unavailable.
Incorrect AWS profile.

Check:
aws sts get-caller-identity
Verify the IAM role attached to the EC2 instance.

**Error 3: AWS AccessDenied**
AccessDenied

Possible cause:
The IAM identity does not have permission to perform the requested AWS operation.

Troubleshooting:
Identify the denied AWS API action.
Check the IAM identity.
Review IAM policies.
Check permission boundaries, resource policies and organization restrictions where applicable.
Add only the required permissions.

**Interview Question**

Q: Why do we install Terraform and AWS CLI on the workstation?
Answer:
"We use Terraform to define and manage AWS infrastructure as code. AWS CLI helps us authenticate, verify resources and troubleshoot AWS operations. Git is used to maintain version history and push Terraform configurations to GitHub."
