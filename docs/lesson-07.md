**LESSON 7: JENKINS SETUP ON SEPARATE EC2**

Objective:
Install Jenkins on EC2-2, independently of the workstation.

**Step 1: Launch Jenkins EC2**

AWS Console:
EC2 → Launch Instances

Configure:
Name: jenkins-server
 
AMI: Ubuntu 24.04 
Instance Type: t3.medium
Storage: 30 GB gp3
Security group: 
SSH 22: Your IP only
Jenkins 8080: Your IP only

Do not expose Jenkins publicly to everyone.

**Step 2: Connect to Jenkins EC2**

ssh -i jenkins-key.pem ubuntu@JENKINS_PUBLIC_IP

**Step 3: Install Java**

sudo apt update
sudo apt install -y fontconfig openjdk-21-jre

Verify:
java -version

**Step 4: Install Jenkins**

sudo mkdir -p /etc/apt/keyrings
sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc] https://pkg.jenkins.io/debian-stable binary/" \
  | sudo tee /etc/apt/sources.list.d/jenkins.list > /dev/null
sudo apt update
sudo apt install jenkins -y

**Step 5: Start Jenkins**

sudo systemctl start jenkins
sudo systemctl enable jenkins

Verify:
sudo systemctl status jenkins

**Step 6: Access Jenkin**s

Open:
http://JENKINS_PUBLIC_IP:8080

Use this HTTP endpoint only for initial setup over a restricted trusted connection. Configure HTTPS for regular use.

Retrieve initial password:
sudo cat /var/lib/jenkins/secrets/initialAdminPassword

Complete setup and install suggested plugins.

**Step 7: Install Jenkins Plugins**

Install:

Pipeline
Git
GitHub
Credentials Binding
AWS Credentials
Pipeline: Stage View

**Step 8: Install Terraform and AWS CLI**

Install Terraform and AWS CLI v2 on Jenkins EC2 using the procedures from Lesson 1.

Verify:

terraform version
aws --version
git --version

**Step 9: Attach IAM Role**

Create a dedicated Jenkins IAM role with the permissions required for Terraform deployment and S3 state access.
Attach it to Jenkins EC2.

Verify as the Jenkins service user:
sudo -u jenkins -H aws sts get-caller-identity

This should return the intended Jenkins IAM identity.

**Lesson 7: Common Errors**

**Error 1: Jenkins service not starting**

Check:
sudo systemctl status jenkins

Logs:
sudo journalctl -u jenkins -n 100 --no-pager

Verify Java:
java -version

**Error 2: Jenkins dashboard inaccessible**

Check:
sudo ss -tlnp | grep 8080
Verify the EC2 security group and Jenkins service.

**Error 3: Terraform works as Ubuntu but not Jenkins**

Check:
sudo -u jenkins -H terraform version
Verify Terraform's executable path and Jenkins environment.

**Interview Question**

Q: Why do you use a separate Jenkins EC2 instance?

Answer:
"We separated the Terraform development workstation from the Jenkins automation server. Developers use the workstation to create and push Terraform configurations. Jenkins retrieves the code from GitHub and performs automated deployments independently."
