# 1. Update system and install Docker
sudo apt-get update
sudo apt-get install -y docker.io curl apt-transport-https
sudo usermod -aG docker $USER
newgrp docker

# 2. Install kubectl
curl -LO "https://k8s.io(curl -L -s https://k8s.io)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
rm kubectl

# 3. Install Helm 3
curl https://githubusercontent.com | bash

# 4. Install kind
[ $(uname -m) = x86_64 ] && curl -Lo ./kind https://k8s.io
chmod +x ./kind
sudo mv ./kind /usr/local/bin/kind
