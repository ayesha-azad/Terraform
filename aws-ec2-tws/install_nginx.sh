#!/bin/bash

sudo yum update -y && sudo yum upgrade 
sudo yum install nginx -y 
sudo systemctl start nginx
sudo systemctl enable nginx 
echo "<h1>Hello from Ayesha Azad's world!</h1>" > /usr/share/nginx/html/index.html