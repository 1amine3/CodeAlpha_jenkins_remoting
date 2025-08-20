pipeline {
    agent {
        label 'arm64' // This job can ONLY run on our special worker
    }
    stages {
        stage('Special ARM Build') {
            steps {
                echo "🏗️ This is building on a special ARM machine!"
                sh 'echo "I am pretending to be on ARM architecture!"'
                sh 'echo "Java version: $(java -version 2>&1 | head -n 1)"'
            }
        }
    }
}