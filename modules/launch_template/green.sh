#!/bin/bash
set -e

# Log user-data output (helpful for debugging)
exec > >(tee /var/log/user-data.log|logger -t user-data -s 2>/dev/console) 2>&1

echo "=== Updating packages ==="
apt-get update -y

echo "=== Installing Nginx ==="
apt-get install -y nginx

echo "=== Enable + start Nginx ==="
systemctl enable nginx
systemctl start nginx


echo "=== Creating custom website ==="
mkdir -p /var/www/customsite

cat <<'EOF' > /var/www/customsite/index.html
<!DOCTYPE html>
<html>
<head>
  <title>My Custom Nginx Website</title>
  <style>
    body { background:#f4f4f4; font-family: Arial, sans-serif; text-align:center; padding-top:100px; }
    h1 { color:#2c3e50; }
  </style>
</head>
<body>
  <h1>Welcome to My Nginx Server 🚀</h1>
  <p>Nginx is successfully installed and configured from EC2 User Data!</p>
</body>
</html>
EOF

echo "=== Configuring Nginx server block ==="
cat <<'EOF' > /etc/nginx/sites-available/customsite
server {
  listen 80;
  server_name _;

  root /var/www/customsite;
  index index.html;

  location / {
    try_files $uri $uri/ =404;
  }
}
EOF

ln -sf /etc/nginx/sites-available/customsite /etc/nginx/sites-enabled/customsite
rm -f /etc/nginx/sites-enabled/default

echo "=== Testing Nginx config ==="
nginx -t

echo "=== Reloading Nginx ==="
systemctl reload nginx

echo "=== DONE: Open http://<EC2-Public-IP> ==="