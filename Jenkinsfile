pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git 'https://github.com'
            }
        }

        stage('Terraform Init') {
            steps {
                sh 'cd terraform && terraform init'
            }
        }

        stage('Terraform Apply') {
            steps {
                sh '''
                cd terraform
                terraform apply -auto-approve
                terraform output -raw monitoring_ip > ../ec2_ip.txt
                '''
            }
        }
	stage('Deploy Docker') {
    		steps {
        		script {
            			def sc_ip = readFile('ec2_ip.txt').trim()
            			// Secure the private key so SSH doesn't complain about "too open" permissions
            			sh "chmod 600 terraform/id_rsa"
            			sh """
            			ssh -o StrictHostKeyChecking=no -i terraform/id_rsa ubuntu@${sc_ip} << 'EOF'
                		cd /home/ubuntu/app/docker
                		docker-compose pull
                		docker-compose up -d
            			EOF
            			"""
        		}
    		}
	}
    }
}

