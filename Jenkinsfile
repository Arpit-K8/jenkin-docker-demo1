pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "arpitk9/DevOps-node-app"
    }

    stages {

        stage('Checkout') {
            steps {
                git 'https://github.com/Arpit-K8/jenkin-docker-demo1'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    docker.build("${DOCKER_IMAGE}")
                }
            }
        }

        stage('Login to DockerHub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'USER',
                    passwordVariable: 'PASS'
                )]) {
                    sh "echo $PASS | docker login -u $USER --password-stdin"
                }
            }
        }

        stage('Push Image') {
            steps {
                script {
                    docker.image("${DOCKER_IMAGE}").push("latest")
                }
            }
        }

        stage('Run Container') {
            steps {
                sh "docker run -d -p 3000:3000 ${DOCKER_IMAGE}"
            }
        }
    }
}