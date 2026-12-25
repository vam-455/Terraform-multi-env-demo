**1. Explain your Terraform project**

Sample answer:
"I worked on a Terraform multi-environment learning project using AWS, GitHub and Jenkins.
We created reusable Terraform modules for VPC, EC2 and Security Groups.
We maintained separate Dev, QA and Prod configurations with environment-specific variables.
Terraform state was stored remotely in Amazon S3 with state locking.
We used two EC2 instances. One was our Terraform development workstation, and the other hosted Jenkins.
Developers pushed Terraform configurations to GitHub.
Jenkins retrieved the code and executed Terraform initialization, validation and planning.
After approval, Jenkins deployed the infrastructure.
We also implemented sequential environment promotion, state isolation and troubleshooting procedures."
Use this wording only for activities you have actually implemented and verified.

**2. Important Interview Questions**

**Terraform**

What is Infrastructure as Code?
What is Terraform?
What is a Terraform provider?
What is a Terraform module?
What is the difference between root and child modules?
What are input variables and outputs?
What is Terraform state?
Why use a remote backend?
What is state locking?
What is Terraform drift?
What is the difference between plan and apply?
What happens if Terraform apply fails?
How do you recover from state corruption?
What is terraform import?
How do you manage multiple environments?

**AWS**

What is a VPC?
What is a subnet?
What is an Internet Gateway?
What is a route table?
What is a security group?
How does EC2 IAM role authentication work?
How do you secure S3?
How do you troubleshoot AWS AccessDenied?
How do you isolate production infrastructure?

**Jenkins**

What is Jenkins?
What is a Jenkinsfile?
What is a declarative pipeline?
What is the difference between Jenkins controller and agent?
How does Jenkins integrate with GitHub?
How does Jenkins authenticate with AWS?
How do you implement manual approval?
How do you prevent concurrent deployments?
How do you troubleshoot failed Jenkins pipelines?
How do you promote infrastructure across environments?

**DAILY COMMAND REFERENCE**

**Terraform**

terraform version
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
terraform output
terraform state list
terraform plan -refresh-only

**AWS**

aws sts get-caller-identity
aws configure get region
aws ec2 describe-instances
aws ec2 describe-vpcs
aws s3 ls

**Git**

git status
git branch
git add .
git commit -m "message"
git push origin main
git log --oneline
git rev-parse HEAD

**Jenkins**

sudo systemctl status jenkins
sudo systemctl restart jenkins
sudo journalctl -u jenkins -n 100 --no-pager
