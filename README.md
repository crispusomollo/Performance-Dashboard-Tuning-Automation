Performance Dashboard & Tuning Automation

---

# 🚀 Oracle Performance Dashboard & Tuning Automation

A **production-oriented Oracle performance monitoring and tuning automation framework** built to demonstrate real-world DBA and Performance Engineering practices.

Automated Oracle performance monitoring, analysis, and HTML dashboard generation using SQL*Plus and Python. Designed for DBAs and DevOps engineers who want repeatable, low-overhead performance visibility with optional tuning insights.

This project automates:

* Performance data collection
* Analysis and tuning insights
* Visual dashboard generation
* Repeatable, scheduled execution

It is designed as a **portfolio project** for **DBA, Performance Engineer, and SRE roles**.

---

## 👨‍💻 Portfolio Context

This repository reflects how I approach Oracle performance engineering in real environments:

* Metrics-driven analysis (not guesswork)
* Clear separation of collection, analysis, and reporting
* Automation-first workflows
* Explainable tuning recommendations
* Audit-friendly outputs

It intentionally avoids black-box tooling to show **deep understanding of Oracle internals**.

---

## 🔍 What This Project Demonstrates

### Performance Analysis

* Top SQL identification (CPU, I/O, elapsed time)
* Wait event analysis
* Session activity inspection
* Resource Manager plan utilization
* Index usage and inefficiency detection

### Tuning & Optimization

* Integration with **SQL Tuning Advisor**
* Evidence-based tuning recommendations
* Focus on high-impact performance issues
* Clear linkage between metrics and actions

### Automation & Reliability

* End-to-end pipeline execution
* Pre-flight environment validation
* Cron-ready scheduling
* Modular, extensible design

---

## 🧩 Architecture Overview

```
Oracle Database
     │
     ▼
SQL Performance Collectors
     │
     ▼
CSV Metrics (reports/csv)
     │
     ▼
Python Analysis & Rules Engine
     │
     ▼
HTML Performance Dashboard (reports/html)
```

This mirrors enterprise monitoring flows while remaining lightweight and portable.

---

## 📁 Repository Structure

```
performance_dashboard/
├── .env
├── README.md
├── verify.py
├── sql/
│   ├── collect_awr_meta.sql
│   ├── collect_top_sql.sql
│   ├── collect_wait_events.sql
│   ├── collect_sessions.sql
│   ├── collect_resource_plan.sql
│   └── collect_index_usage.sql
├── scripts/
│   ├── run_collects.sh
│   ├── run_tuning_advisor.sh
│   ├── pipeline.sh
│   └── schedule_timer.sh
├── analyzer/
│   ├── analyze_dashboard.py
│   ├── dashboard_templates/
│   │   └── index.html.j2
│   └── utils/
│       └── alert_utils.py
└── reports/
    ├── csv/
    └── html/
```

---

## 📂 Component Breakdown

### `sql/` — Performance Data Collectors

Oracle SQL scripts for extracting:

* AWR metadata and context
* Top SQL statements
* Wait events
* Active session metrics
* Resource Manager usage
* Index usage statistics

All outputs are exported in **CSV format** for transparency and reuse.

### `scripts/` — Automation & Orchestration

Shell scripts controlling execution flow:

* SQL data collection
* SQL Tuning Advisor execution
* Full pipeline orchestration
* Scheduled (cron) execution support

### `analyzer/` — Analysis & Dashboard Engine

Python-based logic for:

* KPI evaluation
* Threshold-based alerting
* Tuning insight generation
* HTML dashboard rendering using Jinja2

### `reports/` — Output Artifacts

* `csv/` – Raw collected metrics (audit-friendly)
* `html/` – Generated performance dashboards

---

## ▶️ Execution Flow

1. Validate environment and database access
2. Collect performance metrics via SQL
3. Export metrics to CSV
4. Analyze metrics using Python rules
5. Generate HTML dashboard and alerts

Run the full pipeline:

```bash
./scripts/pipeline.sh
```

---

## 🛠️ Technologies Used

* Oracle Database (AWR, SQL Tuning Advisor)
* SQL / PL/SQL
* Python
* Shell scripting
* Jinja2 (HTML templating)
* Cron / scheduling

---

## 🎯 Design Principles

* **Automation-first** – Minimal manual intervention
* **Explainability** – Every recommendation is backed by metrics
* **Modularity** – Easy to extend with new collectors or rules
* **Transparency** – No hidden logic or proprietary dependencies

---

## 📌 Use Cases

* Daily Oracle performance health checks
* Pre- and post-change performance validation
* SQL tuning and index optimization reviews
* Capacity planning support
* Interview and technical discussion showcase

---

## 🗺️ Roadmap

Planned enhancements:

* ASH-based analysis
* Performance trend baselining
* AWR snapshot comparison
* Severity scoring and SLA impact estimation
* JSON output for external dashboard integration

---

## 💡 Why This Project Matters

This project demonstrates:

* Strong Oracle performance fundamentals
* Practical tuning decision-making
* Automation mindset
* Production-aware engineering practices

It reflects how I would build internal DBA tooling in a real enterprise environment.

