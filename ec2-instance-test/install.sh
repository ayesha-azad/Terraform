#!/bin/bash

# Update system
sudo yum update -y

# Install Apache (httpd)
sudo yum install -y httpd

# Start Apache service
sudo systemctl start httpd

# Enable Apache to start on boot
sudo systemctl enable httpd

# Create a simple modern HTML page
sudo bash -c 'cat > /var/www/html/index.html << "EOF"
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome to My Server</title>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #4facfe, #00f2fe);
            color: white;
            text-align: center;
        }
        .container {
            padding: 100px 20px;
        }
        h1 {
            font-size: 3rem;
            margin-bottom: 10px;
        }
        p {
            font-size: 1.2rem;
            margin-bottom: 20px;
        }
        .btn {
            padding: 12px 25px;
            background: white;
            color: #333;
            border-radius: 25px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        .btn:hover {
            background: #333;
            color: white;
        }
        footer {
            margin-top: 50px;
            font-size: 0.9rem;
            opacity: 0.8;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Welcome to Your EC2 Server</h1>
        <p>Your Apache server is up and running successfully!</p>
        <a href="#" class="btn">Explore More</a>
        <footer>
            <p>Hosted on Amazon Linux with Apache</p>
        </footer>
    </div>
</body>
</html>
EOF'

# Set proper permissions
sudo chmod 644 /var/www/html/index.html

# Restart Apache
sudo systemctl restart httpd

echo "Deployment complete! Visit your EC2 public IP in browser."