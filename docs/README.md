**PART 1: PROJECT OVERVIEW**
**1.1 Technologies Used**

| Technology      | Purpose                          |
|-----------------|----------------------------------|
| AWS             | Cloud infrastructure             |
| Terraform       | Infrastructure as Code           |
| Git             | Version control                  |
| GitHub          | Source code repository           |
| Jenkins         | CI/CD automation                 |
| Ubuntu 24.04    | EC2 operating system             |
| AWS CLI v2      | AWS command-line management      |
| Amazon S3       | Terraform remote state           |
| AWS IAM         | Authentication and authorization |
| Amazon VPC       | Networking                       |
| Amazon EC2      | Compute infrastructure           |
| Security Groups | Network traffic control          |

**1.2 Project Architecture**

                     DEVOPS ENGINEER
                           |
                           |
                           v
                WORKSTATION EC2
                  Ubuntu 24.04
                           |
                 Terraform
                 AWS CLI
                 Git
                 GitHub CLI
                           |
                           |
                    git push
                           |
                           v
                    GITHUB REPO
                           |
                           |
                    Git Checkout
                           |
                           v
                    JENKINS EC2
                     Ubuntu 24.04
                           |
                      Jenkins
                      Terraform
                      AWS CLI
                      Git
                           |
                           |
                  CI/CD Pipeline
                           |
                           v
                    TERRAFORM INIT
                           |
                           v
                  TERRAFORM VALIDATE
                           |
                           v
                    TERRAFORM PLAN
                           |
                           v
                    MANUAL APPROVAL
                           |
                           v
                    TERRAFORM APPLY
                           |
                           v
                       AWS CLOUD
                           |
            +--------------+--------------+
            |              |              |
            v              v              v
          DEV             QA             PROD
            |              |              |
           VPC            VPC            VPC
           EC2            EC2            EC2
           SG             SG             SG
            |              |              |
            +--------------+--------------+
                           |
                           v
                    AMAZON S3
                  REMOTE TF STATE
                           |
                  dev/terraform.tfstate
                  qa/terraform.tfstate
                  prod/terraform.tfstate


**Important architecture concept**

The workstation and Jenkins server are independent.

Workstation EC2:

Used to write Terraform configurations.
Used for manual Terraform testing.
Pushes code to GitHub.

Jenkins EC2:

Retrieves Terraform configurations from GitHub.
Executes Terraform commands.
Uses an AWS IAM role to manage infrastructure.
Controls environment promotion.

There is no requirement for Jenkins to SSH into the workstation.


**PART 2: GITHUB PROJECT STRUCTURE**

Create the following structur:

Terraform-multi-env-demo/
|
|-- README.md
|
|-- .gitignore
|
|-- Jenkinsfile
|
|-- modules/
|   |
|   |-- vpc/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- outputs.tf
|   |
|   |-- security-group/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- outputs.tf
|   |
|   |-- ec2/
|       |-- main.tf
|       |-- variables.tf
|       |-- outputs.tf
|
|-- environments/
|   |
|   |-- dev/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- outputs.tf
|   |   |-- backend.tf
|   |   |-- terraform.tfvars
|   |
|   |-- qa/
|   |   |-- main.tf
|   |   |-- variables.tf
|   |   |-- outputs.tf
|   |   |-- backend.tf
|   |   |-- terraform.tfvars
|   |
|   |-- prod/
|       |-- main.tf
|       |-- variables.tf
|       |-- outputs.tf
|       |-- backend.tf
|       |-- terraform.tfvars
|
|-- docs/
|   |-- lesson-01.md
|   |-- lesson-02.md
|   |-- lesson-03.md
|   |-- lesson-04.md
|   |-- lesson-05.md
|   |-- lesson-06.md
|   |-- lesson-07.md
|   |-- lesson-08.md
|   |-- lesson-09.md
|   |-- lesson-10.md
|   |-- troubleshooting.md
|   |-- interview-questions.md
