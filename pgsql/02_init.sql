-- init-extensions.sql

-- pg_cron 확장은 반드시 'postgres' 데이터베이스에 설치되어야 합니다.
-- 그리고 서버 시작 시 shared_preload_libraries에 로드되어야 합니다.
-- Docker entrypoint 스크립트는 일반적으로 POSTGRES_DB 환경 변수에 의해 생성된 데이터베이스에 연결되므로,
-- pg_cron을 설치하기 위해서는 명시적으로 postgres DB로 전환해야 합니다.

-- pg_cron 확장 생성
-- pg_cron은 shared_preload_libraries에 설정되어 로드되면,
-- CREATE EXTENSION 명령 시 PostgreSQL 내부적으로 pg_catalog 스키마에 필요한 객체를 배치합니다.
-- 따라서 CREATE EXTENSION pg_cron; 뒤에 WITH SCHEMA를 지정하면 오류가 발생합니다.
CREATE EXTENSION IF NOT EXISTS pg_cron;
COMMENT ON EXTENSION pg_cron IS 'PostgreSQL용 간단한 cron 기반 스케줄러';

 -- User Create
 CREATE USER gitea WITH ENCRYPTED PASSWORD 'gitea';
 ALTER USER gitea with superuser;
 CREATE DATABASE gitea;
 GRANT ALL PRIVILEGES ON DATABASE gitea TO gitea;

 -- Set WAL and checkpoint configurations
 ALTER SYSTEM SET wal_level = 'replica';
 ALTER SYSTEM SET synchronous_commit = 'on';
 ALTER SYSTEM SET wal_buffers = '16MB';
 ALTER SYSTEM SET checkpoint_timeout = '5min';
 ALTER SYSTEM SET checkpoint_completion_target = '0.9';
 ALTER SYSTEM SET max_wal_size = '1GB';
 ALTER SYSTEM SET min_wal_size = '80MB';
 
 -- SSL configuration
 ALTER SYSTEM SET ssl = 'on';
 ALTER SYSTEM SET ssl_cert_file = '/etc/ssl/certs/server.crt';
 ALTER SYSTEM SET ssl_key_file = '/etc/ssl/certs/server.key';
 
 -- Reload configuration to apply changes
 SELECT pg_reload_conf();