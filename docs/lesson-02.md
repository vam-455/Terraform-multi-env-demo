**LESSON 2: GITHUB REPOSITORY SETUP**
Objective: Create a GitHub repository to store Terraform configurations and maintain version history.

**Step 1: Create GitHub Repository**
Open GitHub.
Create a repository named: Terraform-multi-env-demo
Choose a private repository if you want to restrict access to the project.

**Step 2: Clone Repository**
On Workstation EC2:
mkdir -p ~/terraform-project
cd ~/terraform-project

Clone:
git clone https://github.com/YOUR_USERNAME/Terraform-multi-env-demo.git

Navigate:
cd Terraform-multi-env-demo

Verify:
git status

**Step 3: Create Terraform Project Directories**
mkdir -p modules/vpc
mkdir -p modules/security-group
mkdir -p modules/ec2

Create environments:
mkdir -p environments/dev
mkdir -p environments/qa
mkdir -p environments/prod

Create documentation directory:
mkdir -p docs

Verify:
tree

**Step 4: Create .gitignore**
nano .gitignore

Add:
# Terraform working directory
**/.terraform/*
 
# Terraform state
*.tfstate
*.tfstate.*
 
# Saved Terraform plans
*.tfplan
 
# Sensitive variables
*.tfvars
*.tfvars.json
 
# Terraform crash logs
crash.log
crash.*.log
 
# Private keys
*.pem
*.key
 
# Local environment files
.env
Important

Do not ignore:
.terraform.lock.hcl

This file records selected provider versions and checksums. It should normally be committed to Git.

**Step 5: Commit Changes**

Check:
git status

Stage files:
git add .

Review staged files:
git diff --cached

Commit:
git commit -m "Initialize Terraform multi-environment project"

Push:
git push origin main

**Lesson 2: Common Errors**
**Error 1: Authentication failed**
remote: Invalid username or token

Cause:
GitHub HTTPS authentication is incorrect.

Solution:
Use a supported GitHub authentication method such as:
GitHub CLI authentication
SSH keys
Fine-grained personal access token

Do not use your GitHub account password for Git HTTPS authentication.

**Error 2: Permission denied**
remote: Permission to repository denied

Cause:
Your GitHub identity lacks permission to push.

Troubleshooting:
git remote -v

Verify:
Repository URL.
GitHub account.
Token permissions.
Branch protection rules.

**Error 3: Non-fast-forward rejection**
Updates were rejected because the remote contains work

Cause:
Remote branch contains commits missing locally.

Check:
git fetch origin
Review differences before rebasing or merging.
Avoid force-pushing shared branches.

**Interview Question**

Q: Why do we use GitHub in Terraform projects?
Answer:
"GitHub provides centralized source control for Terraform configurations. It allows us to review infrastructure changes, maintain version history, collaborate through pull requests and integrate Terraform deployments with Jenkins."
