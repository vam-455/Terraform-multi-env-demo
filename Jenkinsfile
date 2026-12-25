pipeline {

    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
        timeout(time: 60, unit: 'MINUTES')
    }

    parameters {
        choice(
            name: 'ENVIRONMENT',
            choices: ['dev', 'qa', 'prod'],
            description: 'Select Terraform environment'
        )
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
                sh '''
                    aws sts get-caller-identity
                '''
            }
        }

        stage('Terraform Format Check') {
            steps {
                sh '''
                    terraform fmt -check -recursive
                '''
            }
        }

        stage('Terraform Init') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh '''
                        terraform init -input=false
                    '''
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh '''
                        terraform validate
                    '''
                }
            }
        }

        stage('Terraform Plan') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh '''
                        terraform plan \
                          -input=false \
                          -out=tfplan
                    '''
                }
            }
        }

        stage('Review Terraform Plan') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh '''
                        terraform show -no-color tfplan
                    '''
                }
            }
        }

        stage('Manual Approval') {
            steps {
                script {
                    timeout(time: 15, unit: 'MINUTES') {
                        input(
                            message: "Approve Terraform deployment to ${params.ENVIRONMENT}?",
                            ok: 'Approve Deployment'
                        )
                    }
                }
            }
        }

        stage('Terraform Apply') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh '''
                        terraform apply \
                          -input=false \
                          tfplan
                    '''
                }
            }
        }

        stage('Verify Deployment') {
            steps {
                dir("environments/${params.ENVIRONMENT}") {
                    sh '''
                        terraform output
                        terraform state list
                    '''
                }
            }
        }
    }

    post {
        success {
            echo "Terraform pipeline completed successfully."
        }

        failure {
            echo "Terraform pipeline failed."
        }

        aborted {
            echo "Terraform pipeline was aborted."
        }

        always {
            sh '''
                find environments -type f -name tfplan -delete
            '''
        }
    }
}
