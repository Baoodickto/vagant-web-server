#!/bin/bash

echo "--- Bat dau Update he thong ---"
apt-get update

echo "--- Cai dat Apache Web Server ---"
apt-get install -y apache2

echo "--- Xoa thu muc mac dinh cua Apache ---"
rm -rf /var/www/html

echo "--- Tao lien ket (Symlink) tu Synced Folder sang thu muc web ---"
# Đây là bước quan trọng: Nó nối thư mục /vagrant/html (từ máy thật) vào nơi Apache đọc web
ln -fs /vagrant/html /var/www/html

echo "--- Provisioning Hoan Tat ---"