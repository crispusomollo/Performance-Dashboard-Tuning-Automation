#!/usr/bin/env python3
import argparse, os, sys, glob, pandas as pd, matplotlib.pyplot as plt
from jinja2 import Environment, FileSystemLoader
from datetime import datetime

parser = argparse.ArgumentParser()
parser.add_argument("--csv-dir", required=True)
parser.add_argument("--html-dir", required=True)
args = parser.parse_args()

CSV_DIR = args.csv_dir
HTML_DIR = args.html_dir
TSTAMP = datetime.now().strftime("%Y%m%d_%H%M%S")
os.makedirs(HTML_DIR, exist_ok=True)

def latest(pattern):
    files = sorted(glob.glob(os.path.join(CSV_DIR, pattern)), key=os.path.getmtime)
    return files[-1] if files else None

def load_csv(path):
    if not path:
        return pd.DataFrame()
    try:
        return pd.read_csv(path)
    except:
        return pd.DataFrame()

df_sql = load_csv(latest("top_sql_*.csv"))
df_wait = load_csv(latest("wait_events_*.csv"))
df_sess = load_csv(latest("sessions_*.csv"))
df_rplan = load_csv(latest("resource_plan_*.csv"))
df_index = load_csv(latest("index_usage_*.csv"))

img_dir = os.path.join(HTML_DIR, "images")
os.makedirs(img_dir, exist_ok=True)

# Plot 1: Top SQL
if not df_sql.empty:
    plt.figure(figsize=(10,4))
    top = df_sql.head(10)
    plt.barh(top['sql_id'].astype(str), top['elapsed_sec'].astype(float))
    plt.xlabel("Elapsed (s)")
    plt.title("Top 10 SQL by Elapsed Time")
    img1 = os.path.join(img_dir, f"top_sql_{TSTAMP}.png")
    plt.tight_layout()
    plt.savefig(img1)
    plt.close()
else:
    img1 = None

# Plot 2: Wait Events
if not df_wait.empty:
    plt.figure(figsize=(8,4))
    plt.bar(df_wait.head(10)['wait_class'], df_wait.head(10)['wait_s'])
    plt.xticks(rotation=45)
    plt.title("Top Wait Classes")
    img2 = os.path.join(img_dir, f"waits_{TSTAMP}.png")
    plt.tight_layout()
    plt.savefig(img2)
    plt.close()
else:
    img2 = None

sess_summary = df_sess['status'].value_counts().to_dict() if not df_sess.empty else {}

alerts = []
if not df_wait.empty and df_wait['wait_s'].max() > 300:
    alerts.append("High wait times detected (>300s)")
if df_sess.shape[0] > 500:
    alerts.append(f"High session count: {df_sess.shape[0]}")

env = Environment(loader=FileSystemLoader(os.path.join(os.path.dirname(__file__),'dashboard_templates')))
tpl = env.get_template('index.html.j2')

html_out = tpl.render(
    generated_at=datetime.now().isoformat(),
    top_sql_img=os.path.basename(img1) if img1 else None,
    waits_img=os.path.basename(img2) if img2 else None,
    session_summary=sess_summary,
    resource_plan_html=df_rplan.to_html(index=False) if not df_rplan.empty else "<p>No Resource Plan data</p>",
    alerts=alerts
)

with open(os.path.join(HTML_DIR, f"dashboard_{TSTAMP}.html"), "w") as f:
    f.write(html_out)

print("Dashboard generated.")
if alerts:
    print("ALERTS:", alerts)
    sys.exit(1)

