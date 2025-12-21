#!/usr/bin/env python3
import os, glob, sys
CSV_DIR="reports/csv"
HTML_DIR="reports/html"

def latest(pattern):
    files = sorted(glob.glob(os.path.join(CSV_DIR, pattern)), key=os.path.getmtime)
    return files[-1] if files else None

checks = {
    "AWR meta": latest("awr_meta_*.csv"),
    "Top SQL": latest("top_sql_*.csv"),
    "Wait events": latest("wait_events_*.csv"),
    "Sessions": latest("sessions_*.csv"),
}

missing = [k for k,v in checks.items() if v is None]
if missing:
    print("Missing CSVs:", missing)
    sys.exit(2)

dash = sorted(glob.glob(os.path.join(HTML_DIR,"dashboard_*.html")), key=os.path.getmtime)
if not dash:
    print("No dashboard found")
    sys.exit(3)

print("All checks passed. Latest dashboard:", dash[-1])

