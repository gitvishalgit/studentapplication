#!/bin/bash
# Run ONCE on a new Ubuntu 24.04 EC2 instance:  bash setup-ec2.sh
set -e
sudo apt update
sudo apt install -y openjdk-17-jre-headless apache2 mysql-client
mkdir -p /home/ubuntu/app

sudo tee /etc/systemd/system/studentapp.service > /dev/null <<'UNIT'
[Unit]
Description=Student App Backend
After=network.target

[Service]
User=ubuntu
EnvironmentFile=/etc/studentapp.env
ExecStart=/usr/bin/java -jar /home/ubuntu/app/app.jar
Restart=on-failure
RestartSec=10

[Install]
WantedBy=multi-user.target
UNIT

sudo systemctl daemon-reload
sudo systemctl enable studentapp apache2
sudo systemctl start apache2
echo "Server is ready. Now push to GitHub."
