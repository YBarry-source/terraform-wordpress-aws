#!/bin/bash
set -e

apt-get update -y

DEBIAN_FRONTEND=noninteractive apt-get install -y \
  apache2 \
  mariadb-server \
  php \
  libapache2-mod-php \
  php-mysql \
  php-curl \
  php-gd \
  php-mbstring \
  php-xml \
  php-zip \
  wget \
  unzip \
  openssl
  # Start and enable MariaDB
systemctl enable mariadb
systemctl start mariadb

# Define WordPress database details
DB_NAME="wordpress"
DB_USER="wpuser"
DB_PASSWORD=$(openssl rand -hex 16)

# Create the WordPress database and user
mysql <<SQL
CREATE DATABASE ${DB_NAME};
CREATE USER '${DB_USER}'@'localhost' IDENTIFIED BY '${DB_PASSWORD}';
GRANT ALL PRIVILEGES ON ${DB_NAME}.* TO '${DB_USER}'@'localhost';
FLUSH PRIVILEGES;
SQL

# Save database credentials securely
cat > /root/wordpress-db-credentials <<EOF
DB_NAME=${DB_NAME}
DB_USER=${DB_USER}
DB_PASSWORD=${DB_PASSWORD}
EOF

chmod 600 /root/wordpress-db-credentials
# Download WordPress
cd /tmp
wget https://wordpress.org/latest.tar.gz

# Extract WordPress
tar -xzf latest.tar.gz

# Copy WordPress files into Apache's web directory
rm -f /var/www/html/index.html
cp -a /tmp/wordpress/. /var/www/html/
# Load database credentials
source /root/wordpress-db-credentials

# Create WordPress configuration
cp /var/www/html/wp-config-sample.php /var/www/html/wp-config.php

sed -i "s/database_name_here/${DB_NAME}/" /var/www/html/wp-config.php
sed -i "s/username_here/${DB_USER}/" /var/www/html/wp-config.php
sed -i "s/password_here/${DB_PASSWORD}/" /var/www/html/wp-config.php

# Set WordPress file permissions
chown -R www-data:www-data /var/www/html
# Enable and restart Apache
systemctl enable apache2
systemctl restart apache2