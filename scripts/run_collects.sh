#!/usr/bin/env bash
set -euo pipefail
source ../.env

mkdir -p "$CSV_DIR" "$LOG_DIR"
TS=$(date '+%Y%m%d_%H%M%S')
LOG="$LOG_DIR/run_collects_${TS}.log"
echo "[$(date)] Starting collectors..." | tee -a "$LOG"

run_sql () {
  local sqlfile="$1"
  local out="$2"
  echo "[$(date)] Running $sqlfile -> $out" | tee -a "$LOG"
  sqlplus -s "${ORACLE_USER}/${ORACLE_PASS}@${ORACLE_CONNECT}" @"$sqlfile" "$out" >> "$LOG" 2>&1
}

run_sql "../sql/collect_awr_meta.sql" "$CSV_DIR/awr_meta_${TS}.csv"
run_sql "../sql/collect_top_sql.sql" "$CSV_DIR/top_sql_${TS}.csv"
run_sql "../sql/collect_wait_events.sql" "$CSV_DIR/wait_events_${TS}.csv"
run_sql "../sql/collect_sessions.sql" "$CSV_DIR/sessions_${TS}.csv"
run_sql "../sql/collect_resource_plan.sql" "$CSV_DIR/resource_plan_${TS}.csv"
run_sql "../sql/collect_index_usage.sql" "$CSV_DIR/index_usage_${TS}.csv"

echo "[$(date)] Collections complete." | tee -a "$LOG"

