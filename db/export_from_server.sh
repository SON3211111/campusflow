#!/usr/bin/env bash
# 운영 서버(EC2)의 CampusFlow DB를 공개용 샘플 덤프로 내보내는 스크립트
# - 운영 DB는 건드리지 않습니다. 임시 DB(campusflow_public)에 복사한 뒤 그 복사본만 수정해서 덤프합니다.
# - 관리자 계정: admin@campusflow.com / 1234
# - 모든 계정 비밀번호: 1234 (실제 비밀번호 해시를 공개 저장소에 올리지 않기 위함)
# - 이메일 인증 기록(email_verification)은 비웁니다.
#
# 사용법 (EC2에서 campusflow 폴더 안에서):
#   bash db/export_from_server.sh <원래_관리자_이메일>
# 결과: db/init/campusflow_sample.sql
set -euo pipefail

ADMIN_SOURCE_EMAIL="${1:?사용법: bash db/export_from_server.sh <admin@campusflow.com으로 바꿀 원래 관리자 이메일>}"
ADMIN_EMAIL="admin@campusflow.com"
# BCrypt("1234")
PW_HASH='$2a$10$ll/iuJvMkgcezssShvRElO1ueGfE2nWmk46VjmwZJZB/QfyFYAyky'
OUT_DIR="$(cd "$(dirname "$0")" && pwd)/init"
OUT_FILE="$OUT_DIR/campusflow_sample.sql"

CONTAINER="$(docker ps --format '{{.Names}} {{.Image}}' | awk '$2 ~ /^mysql/ {print $1; exit}')"
if [ -z "$CONTAINER" ]; then
  echo "실행 중인 MySQL 컨테이너를 찾지 못했습니다." >&2
  exit 1
fi
echo "MySQL 컨테이너: $CONTAINER"

run_sql() { docker exec -i "$CONTAINER" sh -c 'MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql -uroot --default-character-set=utf8mb4 "$@"' sh "$@"; }
dump()    { docker exec "$CONTAINER" sh -c 'MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysqldump -uroot --default-character-set=utf8mb4 --single-transaction --no-tablespaces --skip-comments --set-gtid-purged=OFF "$@"' sh "$@"; }

SRC_DB="$(docker exec "$CONTAINER" sh -c 'echo "${MYSQL_DATABASE:-campusflow}"')"
TMP_DB="campusflow_public"

echo "1) $SRC_DB → $TMP_DB 복사"
run_sql -e "DROP DATABASE IF EXISTS $TMP_DB; CREATE DATABASE $TMP_DB CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;"
dump --routines --triggers "$SRC_DB" | run_sql "$TMP_DB"

echo "2) 계정 정리"
COUNT="$(run_sql -N "$TMP_DB" -e "SELECT COUNT(*) FROM users WHERE email='$ADMIN_SOURCE_EMAIL';")"
if [ "$COUNT" != "1" ]; then
  echo "관리자로 바꿀 계정($ADMIN_SOURCE_EMAIL)을 찾지 못했습니다." >&2
  run_sql -e "DROP DATABASE $TMP_DB;"
  exit 1
fi
run_sql "$TMP_DB" <<SQL
UPDATE users SET email='$ADMIN_EMAIL' WHERE email='$ADMIN_SOURCE_EMAIL';
UPDATE users SET password='$PW_HASH' WHERE password IS NOT NULL;
DELETE FROM email_verification;
SQL

echo "3) 덤프 생성: $OUT_FILE"
mkdir -p "$OUT_DIR"
{
  echo "-- CampusFlow 샘플 데이터 (운영 서버에서 내보냄: $(date '+%Y-%m-%d'))"
  echo "-- 관리자 계정: $ADMIN_EMAIL / 1234, 그 외 모든 계정 비밀번호: 1234"
  echo "SET NAMES utf8mb4;"
  dump --routines --triggers "$TMP_DB"
} > "$OUT_FILE"

run_sql -e "DROP DATABASE $TMP_DB;"

if grep -q "$ADMIN_SOURCE_EMAIL" "$OUT_FILE"; then
  echo "경고: 덤프에 원래 관리자 이메일이 남아 있습니다. 확인하세요." >&2
fi
echo "완료: $(du -h "$OUT_FILE" | cut -f1)  $OUT_FILE"
