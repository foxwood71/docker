#!/bin/bash

# set -e # Exit immediately if a command exits with a non-zero status
set -u # Treat unset variables as an error when substituting.
echo "custom-entrypoint.sh: 스크립트 실행 시작"

# SSL 키 파일이 마운트되었는지 확인 후 권한 설정
if [ -f "/etc/ssl/certs/server.key" ]; then
  echo "Setting permissions for SSL key file..."
  chown root:postgres /etc/ssl/certs/server.key
  chmod 0640 /etc/ssl/certs/server.key
fi
 
if [ -f "/etc/ssl/certs/server.crt" ]; then
  echo "Setting permissions for SSL certificate file..."
  chown root:postgres /etc/ssl/certs/server.crt
  chmod 0640 /etc/ssl/certs/server.crt
fi

if [ -f "/docker-entrypoint-initdb.d/01_set_config.sh" ]; then
  echo "Setting permissions for 01_set_config.sh file..."
  chown root:postgres /docker-entrypoint-initdb.d/01_set_config.sh
  chmod +x /docker-entrypoint-initdb.d/01_set_config.sh
fi

if [ -f "/docker-entrypoint-initdb.d/02_set_config.sql" ]; then
  echo "Setting permissions for 02_set_config.sql file..."
  chown root:postgres /docker-entrypoint-initdb.d/02_set_config.sql
fi

if [ -f "/docker-entrypoint-initdb.d/03_init-extensions.sql" ]; then
  echo "Setting permissions for 03_init-extensions.sql file..."
  chown root:postgres /docker-entrypoint-initdb.d/03_init-extensions.sql
fi

# 기존 docker-entrypoint.sh를 호출하여 데이터베이스 초기화 및
# /docker-entrypoint-initdb.d/ 스크립트 실행 등 PostgreSQL의 기본 시작 로직을 수행합니다.
echo "PostgreSQL 공식 엔트리포인트 스크립트 실행 중..."
exec /usr/local/bin/docker-entrypoint.sh postgres "$@"