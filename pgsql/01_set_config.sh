#!/bin/bash
set -e

# postgresql.conf 파일 경로 설정 (PostgreSQL 이미지에 따라 다를 수 있음)
PG_CONF="/var/lib/postgresql/data/postgresql.conf"

echo "postgresql.conf 파일에 pg_cron 설정 적용 중..."

# shared_preload_libraries = 'pg_cron' 설정을 추가하거나 수정합니다.
if [ -f "$PG_CONF" ]; then
    if grep -q "^shared_preload_libraries" "$PG_CONF"; then
        # shared_preload_libraries 라인이 있고, 그 값이 비어있지 않다면 pg_cron 추가
        if grep -q "^shared_preload_libraries = '\(.*[^']\)'" "$PG_CONF"; then
            # 이미 pg_cron이 포함되어 있는지 확인하여 중복 추가 방지
            if ! grep -q "shared_preload_libraries = '.*pg_cron.*'" "$PG_CONF"; then
                sed -i "s|^shared_preload_libraries = '\(.*[^']\)'|shared_preload_libraries = '\1,pg_cron'|" "$PG_CONF"
                echo "shared_preload_libraries에 pg_cron이 추가되었습니다."
            else
                echo "shared_preload_libraries에 이미 pg_cron이 포함되어 있습니다."
            fi
        # shared_preload_libraries 라인이 있지만 값이 비어있다면 pg_cron으로 설정
        elif grep -q "^shared_preload_libraries = ''" "$PG_CONF"; then
            sed -i "s|^shared_preload_libraries = ''|shared_preload_libraries = 'pg_cron'|" "$PG_CONF"
            echo "shared_preload_libraries가 pg_cron으로 설정되었습니다."
        else
            # shared_preload_libraries 라인이 있지만 예상치 못한 형식인 경우 (예: 주석 처리된 경우)
            echo "경고: shared_preload_libraries 라인이 예상치 못한 형식입니다. 수동 확인이 필요할 수 있습니다."
            echo "shared_preload_libraries = 'pg_cron'" >> "$PG_CONF" # 일단 추가
        fi
    else
        # shared_preload_libraries 라인이 없으면 새로 추가
        echo "shared_preload_libraries = 'pg_cron'" >> "$PG_CONF"
        echo "shared_preload_libraries 라인이 새로 추가되었습니다."
    fi

    # cron.database_name 설정 추가 또는 수정 (기존 라인이 있으면 업데이트, 없으면 추가)
    if grep -q "^cron.database_name" "$PG_CONF"; then
        sed -i "s|^cron.database_name = .*|cron.database_name = 'postgres'|" "$PG_CONF"
        echo "cron.database_name이 'postgres'로 업데이트되었습니다."
    else
        echo "cron.database_name = 'postgres'" >> "$PG_CONF"
        echo "cron.database_name이 새로 추가되었습니다."
    fi

    # cron.timezone 설정 추가 또는 수정 (기존 라인이 있으면 업데이트, 없으면 추가)
    if grep -q "^cron.timezone" "$PG_CONF"; then
        sed -i "s|^cron.timezone = .*|cron.timezone = 'Asia/Seoul'|" "$PG_CONF"
        echo "cron.timezone이 'Asia/Seoul'로 업데이트되었습니다."
    else
        echo "cron.timezone = 'Asia/Seoul'" >> "$PG_CONF"
        echo "cron.timezone이 새로 추가되었습니다."
    fi

else
    echo "오류: $PG_CONF 파일을 찾을 수 없습니다. pg_cron 설정을 적용할 수 없습니다."
    exit 1
fi

echo "pg_cron 설정이 postgresql.conf에 성code공적으로 적용되었습니다."
pg_ctl -D /var/lib/postgresql/data restart