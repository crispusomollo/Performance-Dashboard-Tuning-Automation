# Performance Dashboard & Tuning Automation

Automated Oracle performance monitoring, analysis, and HTML dashboard generation using SQL*Plus and Python. Designed for DBAs and DevOps engineers who want repeatable, low-overhead performance visibility with optional tuning insights.

---

## Features

- Automated Oracle performance data collection via SQL*Plus
- CSV-based data interchange (easy to audit and extend)
- Python-powered analysis using pandas
- HTML dashboard generation via Jinja2 templates
- Optional SQL Tuning Advisor execution
- Automation-friendly (cron / CI runners)

---

## Prerequisites

Ensure the following are available on the runner machine:

- Oracle Client with **SQL*Plus** configured and accessible in `$PATH`
- **Python 3.8+**
- Required Python libraries:

```bash
pip install pandas matplotlib jinja2 python-dotenv
```

- A valid `.env` file with correct database credentials and connection details

---

## Quick Run (Development)

Navigate to the scripts directory:

```bash
cd week03_perf_monitoring/project_week03_performance_dashboard/scripts
```

Make scripts executable:

```bash
chmod +x *.sh
```

Run the full pipeline:

```bash
./pipeline.sh
```

---

## Execution Flow Diagram

### Text Overview

```text
┌──────────────┐
│   pipeline.sh     │
└──────┬───────┘
         │
         ▼
┌──────────────────────┐
│        SQL Collection Layer │
│        (run_collects.sh)    │
└──────┬───────────────┘
       │
       ▼
┌──────────────────────┐
│        SQL Scripts          │
│        sql/*.sql            │
│                             │
│        • AWR metadata       │
│        • Top SQL            │
│        • Wait events        │
│        • Sessions           │
│        • Resource plans     │
│        • Index usage        │
└──────┬───────────────┘
         │
         ▼
┌──────────────────────┐
│        CSV Outputs          │
│        reports/csv/         │
└──────┬───────────────┘
         │
         ▼
┌──────────────────────┐
│        Python Analyzer      │
│        analyze_dashboard.py │
│        (pandas processing)  │
└──────┬───────────────┘
          │
          ▼
┌──────────────────────┐
│       Jinja2 Templates      │
│       dashboard_templates/  │
└──────┬───────────────┘
       │
       ▼
┌──────────────────────┐
│       HTML Dashboards       │
│        reports/html/        │
└──────────────────────┘
```

### Mermaid Diagram (GitHub-rendered)

```mermaid
graph TD
    A[pipeline.sh] --> B[run_collects.sh]
    B --> C[SQL Scripts
(sql/*.sql)]
    C --> D[CSV Outputs
(reports/csv)]
    D --> E[Python Analyzer
(analyze_dashboard.py)]
    E --> F[Jinja2 Templates]
    F --> G[HTML Dashboards
(reports/html)]

    E --> H[Alert Utils]
    H --> G
```


---

## Directory Structure

```text
performance_dashboard/
├── .env                     # Environment variables (DB credentials, paths)
├── README.md                # Project documentation
├── verify.py                # Pre-flight checks (connectivity, deps, env)
├── sql/                     # SQL collection scripts
│   ├── collect_awr_meta.sql
│   ├── collect_top_sql.sql
│   ├── collect_wait_events.sql
│   ├── collect_sessions.sql
│   ├── collect_resource_plan.sql
│   └── collect_index_usage.sql
├── scripts/                 # Orchestration & automation
│   ├── run_collects.sh
│   ├── run_tuning_advisor.sh
│   ├── pipeline.sh
│   └── schedule_timer.sh
├── analyzer/                # Python analysis & reporting layer
│   ├── analyze_dashboard.py
│   ├── dashboard_templates/
│   │   └── index.html.j2
│   └── utils/
│       └── alert_utils.py
└── reports/                 # Generated outputs
    ├── csv/
    └── html/
```

---

## Output Verification

After a successful run, dashboards will be generated in:

```bash
reports/html/
```

To check the latest generated files:

```bash
ls reports/html | tail -n 5
```

Open the HTML files in a browser to review performance metrics, trends, tuning insights, and alerts.

---

## Notes

- Uses read-only performance views (AWR access required for some metrics)
- Fails fast if environment variables or database connectivity are misconfigured
- Designed for safe execution on production systems
- Easily extensible with additional SQL collectors or alert rules


