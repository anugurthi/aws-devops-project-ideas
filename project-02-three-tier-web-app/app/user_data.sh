#!/bin/bash

# User data script for EC2 instances in 3-tier application
# This script installs and configures a simple web application

set -e

# Update system packages
yum update -y

# Install required packages
yum install -y httpd mysql git

# Start and enable Apache
systemctl start httpd
systemctl enable httpd

# Create application directory
mkdir -p /var/www/html

# Create a simple PHP application
cat > /var/www/html/index.php << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>3-Tier Application</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
        }
        .info-box {
            background: #f0f0f0;
            padding: 20px;
            margin: 20px 0;
            border-radius: 5px;
        }
        h1 { color: #333; }
        .success { color: green; }
        .error { color: red; }
    </style>
</head>
<body>
    <h1>🚀 3-Tier Web Application</h1>
    
    <div class="info-box">
        <h2>Server Information</h2>
        <p><strong>Hostname:</strong> <?php echo gethostname(); ?></p>
        <p><strong>Server IP:</strong> <?php echo $_SERVER['SERVER_ADDR']; ?></p>
        <p><strong>Client IP:</strong> <?php echo $_SERVER['REMOTE_ADDR']; ?></p>
        <p><strong>Time:</strong> <?php echo date('Y-m-d H:i:s'); ?></p>
    </div>
    
    <div class="info-box">
        <h2>Database Connection</h2>
        <?php
        $db_host = getenv('DB_ENDPOINT') ?: '${db_endpoint}';
        $db_name = getenv('DB_NAME') ?: 'appdb';
        $db_user = getenv('DB_USER') ?: 'admin';
        $db_pass = getenv('DB_PASS') ?: '';
        
        if ($db_pass) {
            try {
                $conn = new PDO("mysql:host=$db_host;dbname=$db_name", $db_user, $db_pass);
                echo "<p class='success'>✓ Database connection successful!</p>";
                echo "<p>Connected to: $db_host</p>";
            } catch(PDOException $e) {
                echo "<p class='error'>✗ Database connection failed: " . $e->getMessage() . "</p>";
            }
        } else {
            echo "<p>Database credentials not configured</p>";
        }
        ?>
    </div>
    
    <div class="info-box">
        <h2>Architecture Tier</h2>
        <p><strong>Tier 1:</strong> Application Load Balancer (Frontend)</p>
        <p><strong>Tier 2:</strong> EC2 Auto Scaling Group (Application) ← <em>You are here</em></p>
        <p><strong>Tier 3:</strong> RDS Multi-AZ (Database)</p>
    </div>
</body>
</html>
EOF

# Create health check endpoint
cat > /var/www/html/health << 'EOF'
OK
EOF

# Set permissions
chown -R apache:apache /var/www/html
chmod -R 755 /var/www/html

# Install PHP (Amazon Linux 2)
amazon-linux-extras enable php7.4
yum clean metadata
yum install -y php php-pdo php-mysqlnd

# Restart Apache
systemctl restart httpd

# Create startup script for environment variables
cat > /etc/profile.d/app-env.sh << 'EOF'
export DB_ENDPOINT="${db_endpoint}"
export DB_NAME="appdb"
export DB_USER="admin"
EOF

# Log instance startup
echo "Instance started at $(date)" >> /var/log/app-startup.log
echo "DB Endpoint: ${db_endpoint}" >> /var/log/app-startup.log
