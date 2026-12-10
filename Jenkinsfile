pipeline {
    agent any  // run on any available Jenkins agent

    stages {
        stage('Checkout') {
            steps { checkout scm }  // pull code from the configured repo and branch
        }
        stage('Frontend-Build') {
            steps {
                dir('Frontend') {  // move into the Frontend folder
                    sh 'chmod +x ./build.sh'  // make the script executable
                    sh './build.sh'  // install dependencies and build
                }
            }
        }
    }
    post {
        success { echo 'Frontend build successful!' }  // runs if all stages pass
        failure { echo 'Frontend build failed!' }  // runs if any stage fails
    }
}
