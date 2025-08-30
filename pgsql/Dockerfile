# Dockerfile
FROM postgres:17.5-bookworm

# 1. pg_bigm .deb 파일을 Docker 이미지 빌드 컨텍스트에 복사
#    (이 Dockerfile과 postgresql-17-pg-bigm_1.2-1PIGSTY~bookworm_amd64.deb 파일이 같은 디렉토리에 있어야 합니다.)
COPY postgresql-17-pg-bigm_1.2-1PIGSTY~bookworm_amd64.deb /tmp/
COPY pgsql.key /etc/ssl/certs/server.key
COPY pgsql.crt /etc/ssl/certs/server.crt
# COPY docker-entrypoint-initdb.d/ /docker-entrypoint-initdb.d/
COPY 01_set_config.sh /docker-entrypoint-initdb.d/01_set_config.sh
COPY 02_init.sql /docker-entrypoint-initdb.d/02_init.sql

# root 권한으로 파일 권한 설정
RUN chown root:postgres /etc/ssl/certs/server.key && \
    chmod 0640 /etc/ssl/certs/server.key && \
    chown root:postgres /etc/ssl/certs/server.crt && \
    chmod 0640 /etc/ssl/certs/server.crt && \
    chown root:postgres /docker-entrypoint-initdb.d/01_set_config.sh && \
    chmod +x /docker-entrypoint-initdb.d/01_set_config.sh && \
    chown root:postgres /docker-entrypoint-initdb.d/02_init.sql

# 한글 로케일 및 시간대 설정
RUN apt-get update && apt-get install -y locales \
    postgresql-common \
    postgresql-contrib-$PG_MAJOR \
    postgresql-$PG_MAJOR-cron \
    && sed -i 's/# ko_KR.UTF-8 UTF-8/ko_KR.UTF-8 UTF-8/' /etc/locale.gen \
    && locale-gen ko_KR.UTF-8 \
    && ln -sf /usr/share/zoneinfo/Asia/Seoul /etc/localtime \
    && rm -rf /var/lib/apt/lists/* \
    && dpkg -i /tmp/postgresql-16-pg-bigm_1.2-1PIGSTY~bookworm_amd64.deb || apt-get install -fy \
    && rm -rf /var/lib/apt/lists/* /tmp/postgresql-16-pg-bigm_1.2-1PIGSTY~bookworm_amd64.deb


# Add Pigsty's GPG public key to your system keychain to verify package signatures
#RUN curl -fsSL https://repo.pigsty.io/key | gpg --dearmor -o /etc/apt/keyrings/pigsty.gp

## Get Debian distribution codename (distro_codename=jammy, focal, bullseye, bookworm), and write the corresponding upstream repository address to the APT List file
#ARG DISTRO_CODENAME="bookworm" # postgres:latest (Debian 12)의 코드네임 distro_codename=$(lsb_release -cs) 
#RUN echo "deb [signed-by=/etc/apt/keyrings/pigsty.gpg] https://repo.pigsty.io/apt/infra generic main" | tee /etc/apt/sources.list.d/pigsty-io.list > /dev/null \
#    && echo "deb [signed-by=/etc/apt/keyrings/pigsty.gpg] https://repo.pigsty.io/apt/pgsql ${DISTRO_CODENAME} main" | tee -a /etc/apt/sources.list.d/pigsty-io.list > /dev/null 
#RUN apt-get update
#RUN apt-get install -y --no-install-recommends \
#    curl \
#    gpg \
#   && postgresql-$PG_MAJOR-pg-bigm \

ENV LANG=ko_KR.UTF-8
ENV LC_ALL=ko_KR.UTF-8
ENV TZ=Asia/Seoul

# 인증서 및 설정 파일 복사
#COPY pgsql.crt /etc/ssl/certs/server.crt
#COPY pgsql.key /etc/ssl/certs/server.key
#COPY postgresql.conf /etc/postgresql/postgresql.conf
#COPY pg_hba.conf /etc/postgresql/pg_hba.conf

# 권한 설정 (PostgreSQL이 읽을 수 있도록)
#RUN chown postgres:postgres /etc/ssl/certs/server.crt /etc/ssl/certs/server.key \
#  && chmod 600 /etc/ssl/certs/server.key

# 엔트리포인트 오버라이드 (설정파일 위치 지정)
#CMD ["postgres", "-c", "config_file=/etc/postgresql/postgresql.conf", "-c", "hba_file=/etc/postgresql/pg_hba.conf"]