#!/usr/bin/env bash
set -euo pipefail

username="${USERNAME:-user}"
password="${PASSWORD:-pass}"

htpasswd -cb /etc/nginx/.htpasswd "$username" "$password"

sed -i "s/listen 8080;/listen 8080;/g" /etc/nginx/nginx.default.conf
exec nginx -c /etc/nginx/nginx.default.conf
