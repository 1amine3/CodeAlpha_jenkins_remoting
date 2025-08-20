pipeline {
    agent none // This means the boss doesn't do the work himself
    
    stages {
        stage('Build on Both Workers!') {
            parallel { // This means "do both at the same time"
                
                stage('Worker Number 1') {
                    agent { label 'docker' } // This can run on any worker
                    steps {
                        echo "🛠️ Hello from the first worker!"
                        sh 'echo "My name is: $(hostname)"'
                        sh 'sleep 5' // This just waits for 5 seconds
                        echo "✅ Worker 1 is done!"
                    }
                }
                
                stage('Worker Number 2') {
                    agent { label 'docker' } // This can also run on any worker
                    steps {
                        echo "🔧 Hello from the second worker!"
                        sh 'echo "My name is: $(hostname)"'
                        sh 'sleep 3' // This waits for 3 seconds
                        echo "✅ Worker 2 is done!"
                    }
                }
            }
        }
    }
    
    post {
        always {
            echo "🎉 The build is finished! Both workers helped!"
        }
    }
}