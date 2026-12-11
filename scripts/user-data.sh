
#!/bin/bash
set -euxo pipefail

dnf install -y httpd

systemctl enable httpd
systemctl start httpd

echo "OK" > /var/www/html/health

aws s3 cp s3://ha-project-nikki-2026/index.html /var/www/html/index.html --region ap-southeast-2

chown -R apache:apache /var/www/html
systemctl restart httpd
