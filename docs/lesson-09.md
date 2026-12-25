**LESSON 9: DEV → QA → PROD ENVIRONMENT PROMOTION**

Objective:
Deploy the same reviewed Git revision sequentially across environments.

**Step 1: Understand Promotion**

GitHub
   |
   v
Jenkins
   |
   v
DEV PLAN
   |
DEV APPROVAL
   |
DEV APPLY
   |
DEV VERIFICATION
   |
   v
QA PLAN
   |
QA APPROVAL
   |
QA APPLY
   |
QA VERIFICATION
   |
   v
PROD PLAN
   |
PROD APPROVAL
   |
PROD APPLY
   |
PROD VERIFICATION

**Step 2: Update Jenkinsfile**

Replace the Dev-only pipeline with a sequential promotion pipeline.

The following example shows the core stages. It assumes that the environment variable files are available and that Jenkins uses the correct IAM permissions.

pipeline {
 
    agent any
 
    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 180, unit: 'MINUTES')
    }
 
    environment {
        TF_IN_AUTOMATION = 'true'
        TF_INPUT = 'false'
    }
 
    stages {
 
        stage('Checkout') {
            steps {
                checkout scm
                sh 'git rev-parse HEAD'
            }
        }
 
        stage('Terraform Format') {
            steps {
                sh 'terraform fmt -check -recursive'
            }
        }
 
        stage('Dev') {
            steps {
                dir('environments/dev') {
                    sh '''
                        terraform init -input=false
                        terraform validate
                        terraform plan -input=false -out=dev.tfplan
                        terraform show -no-color dev.tfplan
                    '''
                }
 
                timeout(time: 20, unit: 'MINUTES') {
                    input(
                        message: 'Approve Dev deployment?',
                        ok: 'Deploy Dev'
                    )
                }
 
                dir('environments/dev') {
                    sh '''
                        terraform apply -input=false dev.tfplan
                        terraform output
                    '''
                }
            }
        }
 
        stage('QA') {
            steps {
                dir('environments/qa') {
                    sh '''
                        terraform init -input=false
                        terraform validate
                        terraform plan -input=false -out=qa.tfplan
                        terraform show -no-color qa.tfplan
                    '''
                }
 
                timeout(time: 30, unit: 'MINUTES') {
                    input(
                        message: 'Dev verified. Approve QA deployment?',
                        ok: 'Deploy QA'
                    )
                }
 
                dir('environments/qa') {
                    sh '''
                        terraform apply -input=false qa.tfplan
                        terraform output
                    '''
                }
            }
        }
 
        stage('Prod') {
            steps {
                dir('environments/prod') {
                    sh '''
                        terraform init -input=false
                        terraform validate
                        terraform plan -input=false -out=prod.tfplan
                        terraform show -no-color prod.tfplan
                    '''
                }
 
                timeout(time: 30, unit: 'MINUTES') {
                    input(
                        message: 'QA verified. Approve Production?',
                        ok: 'Deploy Production',
                        submitter: 'terraform-prod-approver'
                    )
                }
 
                dir('environments/prod') {
                    sh '''
                        terraform apply -input=false prod.tfplan
                        terraform output
                    '''
                }
            }
        }
    }
 
    post {
        always {
            sh '''
                rm -f environments/dev/dev.tfplan
                rm -f environments/qa/qa.tfplan
                rm -f environments/prod/prod.tfplan
            '''
        }
    }
}

Important:
The terraform-prod-approver identity must exist and have appropriate Jenkins permissions.
Jenkins administrators may still have elevated approval authority.
Also, terraform output alone does not prove an application is healthy. Add actual smoke tests before production promotion.

**Step 3: Push Changes**

git add Jenkinsfile
git commit -m "Add Terraform environment promotion"
git push origin main

**Step 4: Execute Pipeline**

In Jenkins:

terraform-multi-env-pipeline

Click:

Build Now

Review Dev changes.

Approve Dev.

After verification, review QA.

Approve QA.

After QA validation, review the production plan.

Approve Prod only when authorized.

**Lesson 9: Common Errors**

**Error 1: QA deployment fails**

Result:
Production deployment should not proceed.

Solution:
Investigate QA, correct the configuration and rerun the pipeline.

**Error 2: Production approval unavailable**

Cause:
Incorrect approver identity or Jenkins permissions.

Solution:
Verify the submitter value and Jenkins authorization settings.

**Error 3: Production plan contains unexpected destruction**

Solution:
Abort deployment.
Investigate the Terraform configuration, state and provider settings.

**Interview Question**

Q: How do you promote infrastructure from Dev to Prod?

Answer:
"We use a sequential Jenkins pipeline. The same Git revision is deployed to Dev first, followed by QA and Prod. Each environment has its own Terraform state and variables. We validate each environment and require manual approvals before applying changes, especially in production."
