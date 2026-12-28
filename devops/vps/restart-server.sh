#!/bin/bash

set -e

IP_ADDRESS='127.0.0.1'
VENV='/var/www/HackerNews/src/.venv'
SERVER_ROOT='/etc/hackernews.ryanrickgauer.com'

#---------------------------------------
# Compile JavaScript
#---------------------------------------

echo 'Compiling js...'

cd /var/www/HackerNews/src/hackernews/static/js
node --max-old-space-size=8192 /usr/bin/rollup -c rollup.config.js --bundleConfigAsCjs

#---------------------------------------
# Compile CSS
#---------------------------------------

echo ''
echo ''
echo 'Compiling css...'

cd /var/www/HackerNews/src/hackernews/static/css
sass --quiet style.scss:style.css

#---------------------------------------
# Set up the server
#---------------------------------------

echo ''
echo ''
echo 'Setting up server...'

cd /var/www/HackerNews/src

"$VENV/bin/mod_wsgi-express" setup-server \
    --user www-data \
    --group www-data \
    --server-name hackernews.ryanrickgauer.com \
    --port 3010 \
    --access-log \
    --log-level info \
    --server-root "$SERVER_ROOT" \
    --host "$IP_ADDRESS" \
    --document-root /var/www/HackerNews/src/hackernews/static \
    hackernews.wsgi

#---------------------------------------
# Restart the server
#---------------------------------------

echo ''
echo 'Restarting server...'

"$SERVER_ROOT/apachectl" restart

echo ''
echo 'Server started successfully.'