#!/bin/bash

yum update -y 

yum install httpd -y
systemctl start httpd
systemctl enable httpd

yum install mariadb105-server -y
systemctl start mariadb
systemctl enable mariadb

yum install php php-mysqlnd -y

cd /var/www/html
wget https://wordpress.org/latest.tar.gz
tar -xvzf latest.tar.gz
mv wordpress/* ./
rm -rf wordpress latest.tar.gz
chown -R apache:apache /var/www/html/*
chmod -R 755 /var/www/html/

systemctl restart httpd
