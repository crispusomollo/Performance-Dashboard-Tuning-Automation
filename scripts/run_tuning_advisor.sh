#!/usr/bin/env bash
set -euo pipefail
source ../.env

SQL_ID=${1:-}
OUT="${CSV_DIR}/tuning_${SQL_ID}_$(date '+%Y%m%d_%H%M%S').log"
if [ -z "$SQL_ID" ]; then
  echo "Usage: $0 <sql_id>"
  exit 2
fi

sqlplus -s "${ORACLE_USER}/${ORACLE_PASS}@${ORACLE_CONNECT}" <<EOF > "$OUT"
SET SERVEROUTPUT ON
DECLARE
  l_task VARCHAR2(30);
BEGIN
  l_task := DBMS_SQLTUNE.CREATE_TUNING_TASK(
    sql_id => '$SQL_ID',
    scope => 'COMPREHENSIVE',
    time_limit => 60,
    task_name => 'AUTOTUNE_'||TO_CHAR(SYSDATE,'YYYYMMDD_HH24MISS'),
    description => 'Auto tuning from project');
  DBMS_SQLTUNE.EXECUTE_TUNING_TASK(l_task);
  DBMS_OUTPUT.PUT_LINE('TASK='||l_task);
END;
/
EXIT;
EOF

echo "Tuning run completed. See: $OUT"

