#!/bin/bash
set -e # Exit immediately if a command exits with a non-zero status
set -u # Treat unset variables as an error when substituting.
chown 5050:5050 /certs/server.key
chmod 600 /certs/server.key
chown 5050:5050 /certs/server.crt
chmod 600 /certs/server.crt