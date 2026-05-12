pipeline {
    agent any

    environment {
        IMAGE_NAME = 'ai-devsecops-jenkins-demo'
        IMAGE_TAG  = "${BUILD_NUMBER}"
        SONAR_PROJECT_KEY = 'ai-devsecops-jenkins-demo'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Setup Python') {
            steps {
                sh '''
                    python3 -m venv .venv
                    . .venv/bin/activate
                    pip install --upgrade pip
                    pip install -r requirements.txt
                    mkdir -p reports
                '''
            }
        }

        stage('Secret Scan - Gitleaks') {
            steps {
                sh '''
                    gitleaks detect --source . --report-format json --report-path reports/gitleaks-report.json || true
                '''
            }
        }

        stage('SAST - Bandit') {
            steps {
                sh '''
                    . .venv/bin/activate
                    bandit -r app -f json -o reports/bandit-report.json || true
                '''
            }
        }

        stage('SCA - pip-audit') {
            steps {
                sh '''
                    . .venv/bin/activate
                    pip-audit -r requirements.txt -f json -o reports/pip-audit-report.json || true
                '''
            }
        }

        stage('AI Prompt Security Test') {
            steps {
                sh '''
                    . .venv/bin/activate
                    python security/prompt_security_test.py
                '''
            }
        }

        stage('SonarQube Analysis') {
            steps {
                sh '''
                    sonar-scanner \
                      -Dsonar.projectKey=$SONAR_PROJECT_KEY \
                      -Dsonar.sources=app \
                      -Dsonar.python.version=3.11 || true
                '''
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t $IMAGE_NAME:$IMAGE_TAG .'
            }
        }

        stage('Container Scan - Trivy') {
            steps {
                sh '''
                    trivy image --format json --output reports/trivy-image-report.json $IMAGE_NAME:$IMAGE_TAG || true
                '''
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: 'reports/**/*', allowEmptyArchive: true
        }
    }
}
