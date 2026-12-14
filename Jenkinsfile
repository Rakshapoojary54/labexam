pipeline {
    agent any 
    environment {
            REGISTRY = "localhost:5000"
            IMAGE_NAME = "abh-app"
    }
    stages {
         stage('1.Checkout code') {
             steps {
                 checkout scm
             }
         }
         stage('2.Application Build and Test') {
             steps {
                 bat 'C:\\Python315\\python.exe'
             }
         }
         stage('3.Build & tag docker image') {
             steps {
                 bat "docker buils -t $(REGISTRY)/$(IMAGE_NAME):$(BUILD_NUMBER) ."
             }
         }
         stage('4.Push dockerimage'){
             steps {
                  bat "docker push $(REGISTRY)/$(IMAGE_NAME):$(BUILD_NUMBER)"
             }
         }
    }
    post {
         success {
            echo "Pipeline successfull.Image $(REGISTRY)/$(IMAGE_NAME):$(BUILD_NUMBER) is avilable locally and in docker"
         }
    }
}
