#!/bin/bash
apt-get update -y
apt-get install -y apt-transport-https ca-certificates curl software-properties-common git

# Install Docker
curl -fsSL https://docker.com | apt-key add -
add-apt-repository "deb [arch=amd64] https://docker.com $(lsb_release -cs) stable"
apt-get update -y
apt-get install -y docker-ce
usermod -aG docker ubuntu

# Install Compose
curl -L "https://github.com(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
chmod +x /usr/local/bin/docker-compose

# Setup App
git clone https://github.com /home/ubuntu/app
chown -R ubuntu:ubuntu /home/ubuntu/app
cd /home/ubuntu/app/docker
docker-compose up -d

