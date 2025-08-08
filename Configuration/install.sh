# This script is for intallation of docker and run redis on the server
#!/bin/bash

set -e

echo "####################################### Starting the Installer #######################################"
echo "####################################### Updating the System #######################################"
sudo apt-get update -y

echo "####################################### Installing Required Packages #######################################"
sudo apt-get install -y \
    apt-transport-https \
    ca-certificates \
    curl \
    software-properties-common \
    gnupg-agent

echo "####################################### Adding Docker Repository #######################################"
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo apt-key add -
sudo add-apt-repository -y \
   "deb [arch=amd64] https://download.docker.com/linux/ubuntu \
   $(lsb_release -cs) \
   stable"

echo "####################################### Installing Docker #######################################"
sudo apt-get update -y
sudo apt-get install -y docker-ce docker-ce-cli containerd.io

echo "####################################### Enabling Docker #######################################"
sudo systemctl start docker
sudo systemctl enable docker

echo "####################################### Starting Redis Stack Server #######################################"
sudo docker run -d --name redis-stack-server -p 6379:6379 redis/redis-stack-server:latest

echo "####################################### Starting Redis Insight #######################################"
sudo docker run -d --name redisinsight -p 5540:5540 redis/redisinsight:latest
