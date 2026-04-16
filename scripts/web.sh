#!/bin/bash

# Update system
sudo apt update -y

# Install Apache
sudo apt install apache2 -y

# Start Apache
sudo systemctl start apache2
sudo systemctl enable apache2

# Create simple web page
echo "<h1>AWS 3-Tier Architecture - Web Tier</h1>" > /var/www/html/index.html