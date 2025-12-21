#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source ../.env
mkdir -p "$CSV_DIR" "$HTML_DIR" "$LOG_DIR"

TS=$(date '+%Y%m%d_%H%M%S')
PIPE_LOG="$LOG_DIR/pipeline_${TS}.log"
echo "[$(date)] Starting performance pipeline..." | tee -a "$PIPE_LOG"

# 1. Collect
./run_collects.sh | tee -a "$PIPE_LOG"

# 2. Analyze
python3 ../analyzer/analyze_dashboard.py --csv-dir "$CSV_DIR" --html-dir "$HTML_DIR" | tee -a "$PIPE_LOG"

echo "[$(date)] Pipeline finished." | tee -a "$PIPE_LOG"

