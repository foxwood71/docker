set -e
set -u
chown git:git /certs/server.key
chmod 600 /certs/server.key
chown git:git /certs/server.crt
chmod 600 /certs/server.crt