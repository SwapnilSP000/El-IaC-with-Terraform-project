pipeline {
    agent any

    options {
        timestamps()
        ansiColor('xterm')
        buildDiscarder(logRotator(numToKeepStr: '10'))
        timeout(time: 30, unit: 'MINUTES')
        skipDefaultCheckout(false)
    }

    environment {
        TF_DIR = 'terraform'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'terraform -chdir=$TF_DIR init'
            }
        }

        stage('Terraform Validate') {
            steps {
                sh 'terraform -chdir=$TF_DIR validate'
            }
        }

        stage('Terraform Plan') {
            steps {
                sh 'terraform -chdir=$TF_DIR plan'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh 'terraform -chdir=$TF_DIR apply -auto-approve'
            }
        }
    }

    post {
        success {
            echo 'Pipeline completed successfully.'
        }
        failure {
            echo 'Pipeline failed. Please review the logs.'
        }
        always {
            cleanWs()
        }
    }
}
