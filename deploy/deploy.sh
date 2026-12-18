#!/usr/bin/env bash
# Deploy the resume to ammar-resume.application-site.online
# Usage (from the repository root):
#   sudo bash deploy/deploy.sh
set -euo pipefail

DOMAIN="ammar-resume.application-site.online"
WEBROOT="/var/www/ammar-resume"
HERE="$(cd "$(dirname "$0")/.." && pwd)"

[ "$EUID" -eq 0 ] || { echo "Run with sudo"; exit 1; }

echo ">> Copying site to $WEBROOT"
mkdir -p "$WEBROOT"
rsync -a --exclude ".git" --exclude "deploy" --exclude "docs" --exclude "README.md" --exclude "LICENSE" --exclude ".gitignore" "$HERE/" "$WEBROOT/"
chown -R www-data:www-data "$WEBROOT"
find "$WEBROOT" -type d -exec chmod 755 {} \;
find "$WEBROOT" -type f -exec chmod 644 {} \;

if systemctl is-active --quiet apache2; then
    echo ">> Apache detected"
    cp "$HERE/deploy/ammar-resume-apache.conf" /etc/apache2/sites-available/ammar-resume.conf
    a2enmod headers expires >/dev/null
    a2ensite ammar-resume.conf >/dev/null
    apache2ctl configtest
    systemctl reload apache2
    SERVER=apache
elif systemctl is-active --quiet nginx; then
    echo ">> Nginx detected"
    cp "$HERE/deploy/ammar-resume-nginx.conf" /etc/nginx/sites-available/ammar-resume
    ln -sf /etc/nginx/sites-available/ammar-resume /etc/nginx/sites-enabled/ammar-resume
    nginx -t
    systemctl reload nginx
    SERVER=nginx
else
    echo "!! Neither apache2 nor nginx is running"; exit 1
fi

echo ">> Checking DNS for $DOMAIN"
getent hosts "$DOMAIN" || echo "!! DNS not resolving yet — add the A record first, then run certbot."

echo
echo "Next step (HTTPS):"
echo "   sudo certbot --$SERVER -d $DOMAIN"
echo "Done. Test: http://$DOMAIN"
