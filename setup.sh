#!/bin/bash
sudo apt update && sudo apt install -y nginx
echo "Hello from Terraform VM!" | sudo tee /var/www/html/index.html
