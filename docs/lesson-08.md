**LESSON 8: JENKINS CI/CD PIPELINE**

Objective:
Automate Terraform deployment using Jenkins.

**Step 1: Create Jenkinsfile**

On Workstation EC2:

cd ~/terraform-project/Terraform-multi-env-demo
nano Jenkinsfile

Use the following initial pipeline for Dev deployment.

pipeline {
 
    agent any
 
    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
    }
 
    environment {
        TF_IN_AUTOMATION = 'true'
        TF_INPUT = 'false'
    }
 
    stages {
 
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
 
        stage('Verify AWS Identity') {
            steps {
                sh 'aws sts get-caller-identity'
            }
        }
 
        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -check -recursive'
            }
        }
 
        stage('Terraform Init') {
            steps {
                dir('environments/dev') {
                    sh 'terraform init -input=false'
                }
            }
        }
 
        stage('Terraform Validate') {
            steps {
                dir('environments/dev') {
                    sh 'terraform validate'
                }
            }
        }
 
        stage('Terraform Plan') {
            steps {
                dir('environments/dev') {
                    sh '''
                        terraform plan \
                          -input=false \
                          -out=dev.tfplan
                    '''
                }
            }
        }
 
        stage('Review Plan') {
            steps {
                dir('environments/dev') {
                    sh 'terraform show -no-color dev.tfplan'
                }
            }
        }
 
        stage('Manual Approval') {
            steps {
                timeout(time: 20, unit: 'MINUTES') {
                    input(
                        message: 'Approve Dev deployment?',
                        ok: 'Deploy Dev'
                    )
                }
            }
        }
 
        stage('Terraform Apply') {
            steps {
                dir('environments/dev') {
                    sh 'terraform apply -input=false dev.tfplan'
                }
            }
        }
 
        stage('Verify') {
            steps {
                dir('environments/dev') {
                    sh '''
                        terraform output
                        terraform state list
                    '''
                }
            }
        }
    }
 
    post {
        always {
            sh 'rm -f environments/dev/dev.tfplan'
        }
    }
}

Important:
This pipeline assumes Jenkins receives all required non-sensitive Terraform variable values through GitHub or a configured variable source.
If your .tfvars files are ignored, Jenkins will not automatically receive them.
Do not commit secrets to solve this problem.

**Step 2: Push Jenkinsfile**

git add Jenkinsfile
git commit -m "Add Jenkins Terraform CI/CD pipeline"
git push origin main

**Step 3: Configure Jenkins Job**

Open Jenkins.

Select:
New Item

Name:
terraform-multi-env-pipeline

Choose:
Pipeline

Under Pipeline configuration:

Definition: Pipeline script from SCM
SCM: Git
Enter your GitHub repository URL.

Set:

Branch: */main
Script Path: Jenkinsfile

Save.

**Step 4: Run Pipeline**

Click:

Build Now

Open:

Console Output

Review the plan.

Approve only if the changes are expected.

**Lesson 8: Common Errors**

**Error 1: Jenkinsfile not found**

Cause:
Incorrect branch or Jenkinsfile path.

Solution:
Verify that Jenkinsfile exists in the configured GitHub branch.

**Error 2: No AWS credentials**

Cause:
Jenkins execution environment cannot obtain AWS credentials.

Solution:
Verify the Jenkins EC2 IAM role and execute:
sudo -u jenkins -H aws sts get-caller-identity

**Error 3: Terraform variable missing**

Cause:
Required .tfvars files are not available in Jenkins.

Solution:
Supply non-sensitive values through a reviewed configuration file and sensitive values through a secure credentials mechanism.

**Interview Question**

Q: How does Jenkins automate Terraform?

Answer:
"Jenkins retrieves Terraform configurations from GitHub and executes initialization, validation and planning stages. After reviewing the Terraform plan, an authorized user approves the deployment. Jenkins then applies the saved plan and verifies the infrastructure."
