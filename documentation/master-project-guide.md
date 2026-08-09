# AI-Powered Social Media Engagement Analytics Dashboard
## Complete Industry-Standard Project Guide (Build From Scratch)

> **Document Version:** 1.0 · **Audience:** Final-Year Engineer / Placement Applicant / Portfolio Developer
> **Sections:** 26 · **Estimated Length:** 40–60 A4 pages when exported to Word/PDF
> **Goal:** A single, authoritative blueprint covering architecture, data engineering, ML/NLP, Power BI, DAX, version control, resume, interviews, timeline, and learning path — so the project can be built, documented, and presented end-to-end.

---

# PART A — CONCEPT & PLANNING

---

## 1. Project Overview

### 1.1 Introduction

Social media is the single largest attention marketplace on earth. Every day, brands, creators, influencers, and agencies generate millions of posts across platforms such as Instagram, YouTube, LinkedIn, X (Twitter), Facebook, and TikTok. Behind every post lies a trail of structured numbers (likes, comments, shares, reach, impressions, clicks) and unstructured text (captions, comments, hashtags, DM chatter).

This project builds an **AI-powered analytics dashboard** that:

1. **Ingests and standardizes** social engagement data scattered across platforms.
2. **Cleans and shapes** the data into a consistent analytical model.
3. **Applies NLP** (Natural Language Processing) to understand *what people say* (sentiment: positive/neutral/negative; keywords; hashtags).
4. **Applies Machine Learning** to *predict* what will happen (upcoming engagement, follower growth, campaign success, content popularity, trends).
5. **Serves** the results through a professional, multi-page **Power BI** dashboard driven by **DAX** measures and **Power Query** transformations.

The project is deliberately **portfolio-sized**: it demonstrates production-grade thinking (star-schema modeling, ETL pipelines, reproducible ML, documentation) without requiring cloud infrastructure or live platform API keys.

### 1.2 Problem Statement

Social media management teams face three chronic problems:

| # | Problem | Consequence |
|---|---|---|
| P1 | Data is scattered across platforms and tools (native apps, CSV exports, agency spreadsheets). | No single source of truth; dozens of mismatched spreadsheets. |
| P2 | KPIs are defined differently across teams (likes alone vs engagement rate vs reach). | Inconsistent decisions; apples-to-oranges comparisons. |
| P3 | Analysis is **reactive and manual** — teams find out *afterwards* that a campaign under-performed. | Wasted budget, missed growth windows. |

Add a fourth: **text is ignored**. Every comment and caption holds signals about brand perception and audience interest, yet most teams never read them at scale.

> **One-sentence problem:** *"Teams cannot quickly derive consistent, predictive, and sentiment-aware insight from raw social engagement data, so they optimize campaigns slowly and on intuition rather than evidence."*

### 1.3 Objectives

| # | Objective | Type |
|---|-----------|------|
| O1 | Build a repeatable, documented data pipeline from raw CSV/Excel to clean, modeled tables. | Engineering |
| O2 | Standardize a consistent KPI catalogue (engagement rate, CTR, followers, growth %, ROI). | Analytics |
| O3 | Extract text-level intelligence (sentiment, keywords, hashtags, topics) using NLP. | AI/ML |
| O4 | Train and evaluate models for engagement prediction and campaign-success classification. | AI/ML |
| O5 | Design a star-schema warehouse (SQL + Power BI model) with clean relationships. | Data Modeling |
| O6 | Build a 7-page interactive Power BI dashboard with slicers, drill-through, and DAX. | BI |
| O7 | Package everything for a portfolio: README, docs, resume bullets, interview prep. | Delivery |

### 1.4 Scope

**Included (v1):**
- Batch ingestion from CSV / Excel / simulated API exports.
- Standard data-quality checks: missing values, duplicates, outliers.
- Feature engineering (engagement rate, CTR, hashtag count, posting hour/day, growth %).
- Sentiment analysis (VADER/TextBlob) with positive/neutral/negative labels.
- ML: engagement regression, campaign-success classification, follower-growth forecasting.
- SQL star-schema model (fact + dimension tables).
- Power BI Desktop: 7-page dashboard with DAX measures.
- Version control, README, documentation, and interview/resume collateral.

**Excluded (v1) — listed as future work:**
- Real-time streaming ingestion.
- Live platform API plug-ins (Instagram Graph API etc.).
- Production MLOps, retraining automation, drift monitoring, multi-user Power BI Service governance.
- Write-back / automation (auto-posting, recommendation engines that actually post).

### 1.5 Expected Outcome

- A **clean GitHub repository** with runnable code (`python scripts/run_pipeline.py`).
- CSV/Excel + SQL outputs: cleaned data, engineered features, model predictions, metrics JSON.
- A **star-schema SQL database** (or CSV-equivalent) ready for Power BI.
- A **7-page Power BI dashboard** with drill-through, bookmarks, and dynamic tooltips.
- Prediction and evaluation reports (`reports/model_metrics.json`).
- A documented `PBIX` that can be opened, extended, and presented in an interview.

### 1.6 Business Value

- **Decision Speed:** answers in minutes instead of spreadsheet meetings → faster creative pivots.
- **Budget Efficiency:** know which content/campaigns will perform → spend on what works.
- **Risk Reduction:** sentiment/trend alerts catch reputation crises early.
- **Skill Proof:** proves end-to-end capability in engineering + AI + analytics — highly recruit-relevant.

### 1.7 Success Metrics & KPIs This Project Delivers

| KPI | Definition | Why it matters to a business |
|---|---|---|
| **Engagement Rate (ER %)** | (likes+comments+shares) / reach × 100 | The single most-cited "is content working" metric in social |
| **Reach** vs **Impressions** | unique viewers vs total displays | Distinguishes *how many people* vs *how often* |
| **CTR %** | clicks / impressions × 100 | Measures content's call-to-action pulling power |
| **Follower Growth %** | (new − lost)/base followers × 100 | Measures audience engine efficiency |
| **CPE (Cost Per Engagement)** | spend / total engagements | Aggency pricing & efficiency benchmark |
| **ROAS / ROI** | (revenue − spend)/spend | Justifies the budget; the metric leadership wants |
| **Sentiment Score** | %positive − %negative (or avg compound) | Brand-health proxy; reputation alarm |
| **Prediction MAE / MAPE** | forecast error vs actuals | How trustworthy the AI layer is |
| **Campaign Success %** | campaigns above ROI/ER threshold / total | Portfolio quality view |
| **Best Posting Time / Day** | hour/day with max ER | Automation-ready operational insight |

### 1.8 Primary & Secondary Audiences

| Audience | What they need | Where in dashboard |
|---|---|---|
| **Executives / CMOs** | One-glance health, ROI, growth trajectory | Executive Page, ROI cards |
| **Social Media Managers** | What to post next, best time, top content | Content, AI Recommendation pages |
| **Data / Marketing Analysts** | Verified KPIs, drill-through detail, cohorts | Engagement, Campaign, Audience pages |
| **Recruiters / Interviewers** | Proof of engineering rigor + business sense | README, docs, repo, demo video |

### 1.9 Assumptions & Constraints

- Data is **batch**, not real-time (v1). Refresh daily/weekly.
- Platforms normalize to **4 core channels**: Instagram, YouTube, LinkedIn, X. Extra platforms = added rows, no schema change.
- Capability assumption: a single developer, no paid cloud, no live API keys required in v1.
- All code runs on a **standard laptop** (8–16 GB RAM). 100k–500k row scale is more than enough for a portfolio.

---

## 2. Real-World Use Cases

| Company / Player | How They Use Social Analytics | Project Analogy |
|---|---|---|
| **Meta / Instagram / Facebook** | Content format analysis (Reels vs. Carousel vs. Static), creator collaboration measurement, recommendation of post timing, ad reach vs organic engagement balance. | Our content + engagement visuals and post-time features. |
| **YouTube** | CTR/watch-time diagnostics, ranking which video attracts the best watch-to-return ratio, audience retention. | Content-performance ranking visuals. |
| **LinkedIn** | B2B thought-leadership analytics, lead-gen attribution, "what content grows an audience" insight. | Audience-insights page with platform KPIs. |
| **X (Twitter)** | Real-time sentiment and trend-pulse monitoring for brand health, crisis detection. | NLP sentiment model + trend flags. |
| **Amazon** | Social buzz correlation with product launches — pairs social sentiment with sales velocity. | Sentiment + ROI cross-analysis. |
| **Netflix** | Optimize show marketing investment by measuring social excitement leading to signups. | Follower-campaign prediction. |
| **Spotify / Apple** | Campaign- and playlist-driven growth analytics, artist engagement signals. | Campaign ROI dashboard. |
| **Marketing Agencies** | Multi-client benchmark reporting, cross-client KPI benchmarking, ROI storytelling for retainers. | Executive + Campaign dashboards, multi-platform views. |
| **Public Health / NGOs** | Crisis monitoring via social sentiment (misinformation/desperation detection). | Sentiment dashboard with negative-driving insight. |

### 2.1 What "Social Media Analytics" Actually Means (Concept Model)

| Layer | Question it answers | Real-world tool/technique | This project's equivalent |
|---|---|---|---|
| **Descriptive** | What happened? | Native analytics (Meta Insights, YouTube Studio) | KPI/Executive/Content pages |
| **Diagnostic** | Why did it happen? | Heatmaps, cohort/funnel analysis, anomaly alerts | Engagement scatter, decomposition, key influencers |
| **Predictive** | What will happen? | Engagement forecasting, budget simulation | ML + Prophet forecast pages |
| **Prescriptive** | What should we do? | Content calendars, alerting, automation | AI Recommendation page |

### 2.2 Platform-by-Platform Analytics Playbook

| Platform | Typical KPIs a brand tracks | Best analytics practice | Dashboard mapping here |
|---|---|---|---|
| **Instagram/Meta** | Reach, ER, saves, profile visits, follower growth, Reels vs Carousel | Compare format performance + best post time | Content + Engagement pages, format filter |
| **YouTube** | CTR, watch time, avg view duration, subscriber gains | Rank videos by retention; correlate upload day | Content matrix, CTR gauge |
| **LinkedIn** | Impressions by connection-tier, follower growth, lead clicks | Track thought-leadership velocity; profile-impression ratio | Audience + CTR visuals |
| **X/Twitter** | Impressions, likes, retweets, replies, engagement rate | Real-time sentiment pulse; hashtag monitoring | Sentiment + Trend pages |

### 2.3 Real Business Story Examples (interview gold)

1. **E-commerce brand launches a product line** → team tracks sentiment + CTR across 3 platforms, learns Reels outperform static by 3× ER, reallocates 60% budget → sales up 25%. Your dashboard reproduces this: platform×format heatmap.
2. **Agency client, 5 brands** → consolidated ROI dashboard lets agency prove value per campaign and retain the contract. Your Campaign + ROI pages model this.
3. **Influencer management** → CPE-per-creator table identifies which "top" creators are overcharged vs micro-influencers who over-deliver. Your Influencer Analytics visuals model this.
4. **Crisis detection** → negative-sentiment spike on X flagged in 4 hours instead of 2 weeks; PR responds early. Your Sentiment page models the detection layer.

Understanding these four stories lets you answer the interviewer's favorite question: *"How would you use this in a real company?"*

---

## 3. Functional Requirements

The dashboard must let an analyst answer: *"On each platform, which posts, campaigns, creators, and content work — and what is likely to work next?"*

### 3.1 Modules (pages & feature areas)

| # | Module | Core Purpose |
|---|--------|--------------|
| FR1 | Login (optional) | (Optional for v1) Simple authentication; in Power BI Service this becomes row-level security (RLS). |
| FR2 | Executive Dashboard | Top-line view: totals, trend, platform comparison in one glance. |
| FR3 | KPI Dashboard | Numeric KPIs with target-vs-actual and trend context. |
| FR4 | Engagement Dashboard | Likes/comments/shares breakdown by platform, time, content. Emphasis on engagement rate. |
| FR5 | Campaign Analytics | Campaign-level performance, ROI, budget-vs-results, success classification. |
| FR6 | Audience Insights | Followers by platform, growth curve, audience types/Demographics, location. |
| FR7 | Content Analytics | Post-level performance: best post, content type, hashtag performance, timeliness. |
| FR8 | Sentiment Analysis | Text intelligence: positive/neutral/negative share, keywords, hashtags, topics. |
| FR9 | Influencer Analytics | Per-creator KPIs: reach, engagement, growth, cost-per-engagement. |
| FR10 | ROI Dashboard | Spend vs revenue, cost-per-metric, return-on-ad-spend (ROAS). |
| FR11 | Trend Dashboard | Time-series analysis: moving averages, seasonality, emerging trends. |
| FR12 | Forecast Dashboard | Projections from Python ML models + DAX forecasting. |
| FR13 | AI Recommendation Dashboard | Actionable recommendations driven by rules + models (beat the baseline, top creator, best posting time). |

### 3.2 User Actions (interactions)

- Global **filters/slicers**: date range, platform, campaign, content type, influencer, sentiment.
- **Drill-through**: from KPI card → granular post-level detail page.
- **Tooltips**: hover for contextual breakdowns (time-series tooltip).
- **Bookmarks & buttons**: navigate Summary ↔ Detail, toggle AI recs.
- **Export**: export tables to CSV/Excel and schedules for reporting.

### 3.3 Page-Level Functional Specification (what must exist *on* each page)

| Page | Must display | Must allow | Data source |
|---|---|---|---|
| **Executive** | Total engagement, reach, ER%, followers cards; trend line; platform bar | Date + platform slicing | fact_engagement + dim_date |
| **KPI** | Targets vs actuals (gauge + conditional cards) | Campaign selection | fact + dim_campaign |
| **Engagement** | ER% by platform/content, likes/comments/shares ratio, best time heatmap | Drill to post list | fact + dim_content + dim_date |
| **Campaign** | Budget vs spend vs revenue, ROI waterfall, success flags | Drill-through to post detail | fact + dim_campaign |
| **Audience** | Follower curve, growth %, audience type donut, geo map | Location/segment filters | dim_influencer + fact |
| **Content** | Post treemap vs matrix, hashtag word cloud, top creators | Drill-through to post detail | dim_content + nlp outputs |
| **Sentiment** | %positive/neutral/negative, compound trend, topic bars | Keyword/sentiment filter | nlp outputs + fact |
| **Influencer** | CPE, ER by creator, follower delta | Creator search | dim_influencer + fact |
| **ROI** | Spend/revenue/ROAS cards, platform ROI, breakeven line | Date range only (no deep drill) | fact + dim_campaign |
| **Trend** | Moving averages, seasonality, anomaly markers | Metric picker | fact + dim_date |
| **Forecast** | Predicted vs actual line, confidence band, upcoming peaks | Horizon slider (what-if) | ML outputs + fact |
| **AI Recommendations** | "Post at 10am Tuesdays", "Boost this Reel", "Creator X over-indexes" | Toggle rec set via bookmark | rule-engine over features |

### 3.4 Acceptance Criteria (Definition of Done per requirement)

Each functional requirement above should pass measurable acceptance criteria, e.g.:

- **FR4 Engagement:** given a platform×date filter, ER% = (likes+comments+shares)/reach×100 recalculates in <2 s and matches the DAX definition; slicers cross-filter all visuals on page.
- **FR8 Sentiment:** ≥95% of non-empty captions receive a label; dashboard shows positive/neutral/negative ratios summing to 100% and a compound score time-series.
- **FR13 AI Recs:** at least 5 rule-based recommendations render, each explains its logic ("because ER% is 2.1× median").

> Keep this spec visible while building — every page you finish should be ticked against Section 3.3 and 3.4.

---


## 4. Non-Functional Requirements

| Area | Requirement | Implementation |
|---|---|---|
| **Performance** | Page load under a few seconds for 100k+ rows; DAX optimized (avoid heavy row-by-row). | Star schema, limited columns imported, efficient measures, aggregation. |
| **Scalability** | Data volumes grow: 100k → 5M rows. Design idempotent batch ETL; stored aggregation tables when possible. | Incremental data refresh, partitioning by date. |
| **Security** | No credentials in the repository. Row-level security (RLS) in Power BI Service. Use `.env`/config files ignored by git. | `config.py` + `.env` + `.gitignore`. |
| **Usability** | Executive insight within 30 seconds. Consistent slicers, conditional formatting, clean layout. | Few focused pages; consistent navigation. |
| **Reliability** | Pipeline idempotent & re-runnable; any failure leaves clear output/log. | Validation gates: `assert` on columns, try/except, logging. |
| **Maintainability** | Modular code (`ingestion → preprocessing → features → nlp → ml`) with docstrings, typed signatures, and Pylint/Black-enabled code. | `scripts/` layering + tests folder. |

### 4.1 Measurable Targets (so "good" is not a feeling)

| NFR | Measurable target | How to verify |
|---|---|---|
| Performance | DAX pages render <3 s on 100k rows | Power BI Performance Analyzer ≤3 s trend |
| Scalability | Pipeline reruns 2× with identical output; +10× rows without code change | `pytest` idempotency + a 1M-row smoke run |
| Security | `git grep` finds zero secrets; `.env` ignored | manual scan + `.gitignore` review |
| Usability | New user finds the "best posting time" in ≤60 s unassisted | mini usability walkthrough |
| Reliability | Pipeline failures produce a non-zero exit code + log line | fault injection test (feed a bad CSV) |
| Maintainability | `pylint` score ≥8.0 on `scripts/`; every public function has docstring | `pylint scripts/` |

### 4.2 Security Best Practices (v1)

- Store API keys in environment variables (`.env`), never hard-code.
- `.gitignore` must include `.env`, `*.key`, `.pem`, large data blobs, PBIX credentials cache.
- For Power BI Service: enable **RLS** with a `username()`-based role; test with two personas.
- **Principle of least privilege**: if you add SQL Server, create a dedicated read-only login for Power BI.

> Recording these NFRs and how you verified them is a strong interview talking point — businesses care as much about *reliability and security cost* as the dashboard itself.

---

## 5. Complete Technology Stack

| Tier | Technology | Why |
|---|---|---|
| **Language** | Python → for data engineering, ML, NLP, automation. Largest ecosystem. | |
| **Data Processing** | pandas & NumPy → dataframe/analysis champs; pandas handles real-world messy data. | |
| **Visualization (analysis)** | Matplotlib, Seaborn, Plotly | Exploratory analyses and chart types that feed BI layouts. |
| **NLP** | NLTK, TextBlob, VADER | Sentiment/lexicon-based; runs offline on a laptop and explains well in interviews. |
| **Word Clouds** | wordcloud | Great for AI dashboard visuals — shows top hashtags/keywords at a glance. |
| **Machine Learning** | scikit-learn | Regression, classification, pipelines, metrics; simple API. |
| **Forecasting** | Prophet, statsmodels | Seasonal trend forecasting; ARIMA/stats for baselines. |
| **SQL** | SQL Server (optional), sqlite fallback | Star-schema modeling practice; Power BI can also use CSV directly. |
| **Database Connectivity** | SQLAlchemy, pyodbc | Load Python outputs into SQL. |
| **Power BI** | Power BI Desktop (pbix), Power Query (M), DAX | The presentation layer; write models, measures, visuals. |
| **Excel/CSV** | Excel for manual dossier, CSV for neutral interchange | Universal compatibility with Power BI / Python. |
| **REST APIs** | requests | Optional: bring real data via public APIs (api-key-free) for the demo record. |
| **Version Control** | Git + GitHub / GitHub Desktop | Repo lifecycle, portfolio, teamwork. |
| **IDE** | VS Code + Jupyter Notebooks | Scratch-and-verify vs production-code: Jupyter for exploration, scripts for code. |
| **Packaging** | `requirements.txt`, `venv/conda` | Reproducible environment. |

### Why this combination?
- **Python** = best free stack for data ingestion, modeling, and NLP fast.
- **Power BI** = the most recruiter-listed BI tool; converts modeled tabular data into a polished, self-service dashboard.
- **SQL** shows database rigor (keys, schemas, relationships) and is universally asked in interviews.
- **Git/GitHub** makes it a shareable, verifiable portfolio with a history.

---

## 6. Software Installation Guide

### 6.1 Prerequisites — Windows/Mac/Linux

Install in this order. Everything below can then run together.

### 6.1.1 Python 3.11+

Windows:
1. Download from https://www.python.org/downloads/
2. Run the installer → **check** *“Add Python to PATH”* (critical!).
3. Click Install.
4. Verify in a new terminal:

```bash
python --version
# Python 3.11.x
```

macOS/Linux:
- (Recommended) Homebrew: `brew install python` or apt: `sudo apt install python3`.

### 6.1.2 VS Code

1. https://code.visualstudio.com/ → Download → Install (accept defaults).
2. Launch VS Code → Extensions (Ctrl+Shift+X) → Install:
   - **Python** (Microsoft)
   - **Jupyter**
   - **Pylance**
   - **markdownlint** (keep docs readable)
3. Open the project folder via `File → Open Folder`.

### 6.1.3 Power BI Desktop

1. **Option A (Excel / Microsoft Store):** `ms-windows-store://pdp/?productId=...` — Install from Microsoft Store.
2. **Option B (direct):** Download from **Microsoft Power BI Desktop** page (https://powerbi.microsoft.com/desktop/).
3. Install → sign-in with a free Microsoft account (required, even free).
4. Verify: create a new report, `File → Options and settings → Options → Preview features` (enable if required).

> **Note:** Power BI Desktop is Windows-only. Mac users can use Parallels/VM, or Power BI Service (web) or Power BI Report on the web. This project targets **Windows + Desktop**.

### 6.1.4 Git

```bash
# Windows: Git for Windows → https://git-scm.com/
git --version
```

Configure once (replace with your name/email):

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

### 6.1.5 GitHub Desktop (optional but recommended)

1. Download → https://desktop.github.com/
2. Sign in with your GitHub account.
3. Clone or open the repository visually; stage/commit/push via the GUI.

### 6.1.6 SQL Server (optional)

SQL Server **Developer Edition** is free for non-production:

1. https://www.microsoft.com/.../sql-server-downloads → download the Developer edition `.exe`.
2. Run the installer → pick **Basic** (or custom).
3. During Basic: choose it creates a `MSSQLSERVER` instance bound to port 1433.
4. Install SSMS (SQL Server Management Studio): https://aka.ms/ssmsfullsetup → connect to `localhost`.
5. Optional: use **Azure SQL Database** (free tier) or **DuckDB/SQLite** (`sqlite3`, simpler) if you prefer not to install a DBMS.

**Fallback for this guide:** you don't *need* SQL Server — Python can export CSVs and Power Query models can run straight from PowerBI. SQL Server used when you want a full warehouse feel.

### 6.2 Virtual Environment (recommended)

```bash
cd C:\Users\sania\Desktop\PROJECT\POWERBI
python -m venv .venv
# Activate
# Windows:
.venv\Scripts\activate
# macOS/Linux:
source .venv/bin/activate
```

### 6.3 Install project requirements

```bash
pip install --upgrade pip
pip install -r requirements.txt
```

The `requirements.txt` file is committed: [requirements.txt](../requirements.txt) contains:

```text
pandas
numpy
matplotlib
seaborn
scikit-learn
nltk
textblob
vaderSentiment
wordcloud
openpyxl
plotly
requests
sqlalchemy
pyodbc
statsmodels
prophet
joblib
```

### 6.4 NLTK data (once)

```bash
python -c "import nltk; nltk.download('punkt'); nltk.download('stopwords'); nltk.download('vader_lexicon')"
```

### 6.5 Verify installation

```bash
python -c "import pandas, numpy, sklearn, nltk, textblob; print('OK', pandas.__version__)"
```

### 6.6 Quick Install Reference (one-shot table)

| Tool | Where to get it | Verify with |
|---|---|---|
| Python 3.11+ | https://www.python.org/downloads/ | `python --version` |
| VS Code | https://code.visualstudio.com/ | `code --version` |
| Power BI Desktop | Microsoft Store or powerbi.microsoft.com/desktop | launch app |
| Git | https://git-scm.com/ | `git --version` |
| GitHub Desktop | https://desktop.github.com/ | launch app |
| SQL Server Dev | microsoft.com → SQL Downloads | SSMS connect to `localhost` |

### 6.7 Common Installation Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `python` not recognized in terminal | PATH not set / new terminal not opened | Re-run installer (✅ *Add to PATH*), open a *new* terminal |
| `pip` fails with "externally managed environment" | Linux PEP-668 protected env | Use `python -m venv .venv` and work inside it |
| `conda` command not found | Anaconda not on PATH | Reinstall or add Anaconda "Scripts" to PATH |
| Power BI won't install on Mac | PBI Desktop is Windows-only | Parallels/VM, or use Power BI Service in browser |
| `pyodbc` import error | No ODBC driver installed | Install "Microsoft ODBC Driver 18 for SQL Server" |
| `prophet` build error on Windows | Needs cmdstanpy toolchain | Install with `pip install cmdstanpy` first, or use `statsmodels` fallback |
| Unicode rows read as garbage | File saved with wrong encoding | Save CSVs as **UTF-8 with BOM** (Power BI friendly), read with `encoding='utf-8'` |

> Keep 6.7 open while following 6.1–6.5 — 80% of setup pain is PATH, venv, and encoding.

---

## 7. Python Libraries

| Library | Why | Install |
|---|---|---|
| `pandas` | Dataframes, ingest/clean/transform; the single most important data-eng library. | `pip install pandas` |
| `numpy` | Engine behind pandas; linear algebra, arrays; required by many others | `pip install numpy` |
| `matplotlib` | Rich plotting engine; base for custom EDA graphics. | `pip install matplotlib` |
| `seaborn` | Statistical-plots wrapper over matplotlib; attractive, `distplot`, `heatmap`. | `pip install seaborn` |
| `plotly` | Interactive web graphs for notebooks. | `pip install plotly` |
| `scikit-learn` | Uniform, tested API for regression/classification; `Pipeline`, metrics, CV. | `pip install scikit-learn` |
| `nltk` | Tokenization, stopwords, stemming, lexicon tools. | `pip install nltk` |
| `textblob` | Simple high-level NLP wrapper (uses pattern + NLTK) for sentiment/polarity. | `pip install textblob` |
| `vaderSentiment` | Specialized social-text sentiment; ideal for short, slang- heavy text. | `pip install vaderSentiment` |
| `wordcloud` | Generates keyword/hashtag word clouds. | `pip install wordcloud` |
| `openpyxl` | Read/write `.xlsx` files in Python without Excel installed. | `pip install openpyxl` |
| `statsmodels` | Statistical models — ARIMA, decomposition, seasonality. | `pip install statsmodels` |
| `prophet` | Facebook Prophet — scale-lexible seasonal forecasting. | `pip install prophet` |
| `requests` | HTTP client for optional REST API ingestion. | `pip install requests` |
| `sqlalchemy` | ORM/engine to write DataFrames → SQL. | `pip install sqlalchemy` |
| `pyodbc` | ODBC driver used by sqlalchemy/pandas to reach SQL Server. | `pip install pyodbc` |
| `joblib` | Save/load trained sklearn models + predictions. | `pip install joblib` |

**Command-copy-paste:**

```bash
pip install pandas numpy matplotlib seaborn plotly scikit-learn nltk textblob vaderSentiment wordcloud openpyxl statsmodels prophet requests sqlalchemy pyodbc joblib
```

### 7.1 The Master `pip` Command (as requested)

```bash
pip install pandas numpy matplotlib seaborn scikit-learn nltk textblob wordcloud openpyxl plotly requests
```

### 7.2 Install In Logical Groups (easier to debug)

```bash
# Data processing core
pip install pandas numpy openpyxl

# Visualization & EDA
pip install matplotlib seaborn plotly

# Machine Learning
pip install scikit-learn joblib

# Natural Language Processing
pip install nltk textblob vaderSentiment wordcloud

# Forecasting & statistics
pip install statsmodels prophet

# Data sources & SQL connectivity
pip install requests sqlalchemy pyodbc
```

### 7.3 "Which library do I reach for?" Decision Guide

| Task | Reach for | Why |
|---|---|---|
| Ingest / clean / join tables | pandas | The dataframe workhorse |
| Math on arrays / fast numerics | numpy | Vectorized ops underneath pandas |
| Quick EDA charts | seaborn | Statistical plots in one line |
| Interactive notebook charts | plotly | Hover/z oom for exploration |
| Train a model + metrics | scikit-learn | Uniform fit/predict API |
| Sentiment of short/slangy text | vaderSentiment | Built for social media language |
| Read/write Excel | openpyxl | No Excel installation required |
| HTTP calls to APIs | requests | Simple `requests.get()` |
| Save trained models | joblib | Fast pickle for sklearn artifacts |
| Seasonal forecasting | statsmodels / prophet | ARIMA / Prophet pipelines |

> **Rule of thumb:** if the task is tabular → pandas; if it is math/array → numpy; if it needs a model → sklearn; if it is text → NLTK/VADER; if it needs to be seen by a human → Power BI.

---

# PART B — DATA ENGINEERING

---

## 8. Folder Structure

```text
Project/  (repo root: C:\Users\sania\Desktop\PROJECT\POWERBI)
│
├── data/
│   ├── raw_data/            ← source files (CSV imports / Excel dumps) — never edited here
│   ├── cleaned_data/        ← output of cleaning step (schema-fixed)
│   ├── processed_data/      ← feature-engineered + ML/NLP outputs (ready for Power BI)
│   └── external_data/       ← reference data (platform-of-profiles, benchmarks)
│
├── notebooks/               ← Jupyter notebooks: EDA, one-per-stage stories
│
├── scripts/                 ← production Python packages (importable, tested)
│   ├── ingestion/           ← load_data.py
│   ├── preprocessing/       ← clean_data.py
│   ├── feature_engineering/ ← build_features.py
│   ├── nlp/                 ← sentiment.py
│   ├── ml/                  ← train_models.py
│   ├── export/              ← export_data.py
│   ├── config.py            ← paths + constants (env-driven)
│   └── run_pipeline.py      ← orchestrator: end-to-end run
│
├── sql/                     ← schema.sql + seed_sample_data.sql
│
├── models/                  ← saved .joblib model artifacts
│
├── powerbi/
│   ├── pbix/                ← final .pbix deliverables
│   ├── templates/           ← date-table / measure-table templates (.dax)
│   └── dax_library/         ← core_measures.dax, advanced_measures.dax
│
├── reports/                 ← model_metrics.json, EDA summaries, insight docs (generated)
│
├── dashboard/               ← screenshots/preview images for portfolio
│
├── documentation/           ← this guide + wireframe, catalogs, interview Q&A, ATS bullets
│
├── assets/                  ← static images, logos, PowerPoint/PDF export sandbox
│
├── tests/                   ← pytest unit tests (clean/functions sanity)
│
├── requirements.txt
├── .gitignore
└── README.md
```

### Folder responsibilities

| Folder | Lives / Purposes | Do not commit |
|---|---|---|
| `data/raw_data` | original uploads | raw data larger than ~25MB, secrets |
| `data/cleaned_data` | cleansing outputs | — |
| `data/processed_data` | feature + prediction tables | — |
| `notebooks/` | EDA, story | big notebooks (commit thin) |
| `scripts/` | reusable code | `__pycache__` |
| `sql/` | schema + seed | — |
| `models/` | `.joblib` artifacts (fetch in pipeline) | (small—ok to commit, or use git-lfs) |
| `reports/` | metrics + narrative | oversized PNGs could go to LFS |
| `powerbi/` | PBIX + templates + DAX | secrets in credentials |
| `documentation/` | this guide + docs | |
| `dashboard/`, `assets/` | screenshots/slides | — |
| `.gitignore` | excludes outputs so repo stays slim | — |

---

## 9. Dataset Planning

### 9.1 Core columns (must-have)

| Column | Type | Example | Notes |
|---|---|---|---|
| `post_id` | string | `IG-00042` | unique key per post |
| `platform` | string | `Instagram, YouTube, LinkedIn, X` | normalize to standard set |
| `post_date` | datetime | `2024-05-14 18:30:00` | basis of all time analytics |
| `content_type` | string | `Reel, Carousel, Video, Text, Image` | derived grouping |
| `caption` | text | … | NLP source |
| `hashtags` | text | `#data, #analytics` | NLP/split source |
| `likes` | int | 1200 | raw engagement |
| `comments` | int | 34 | raw engagement |
| `shares` | int | 12 | raw engagement |
| `reach` | int | 8000 | how many saw it |
| `impressions` | int | 11000 | how many times displayed |
| `clicks` | int | 210 | link clicks (where present) |
| `follower_count_at_post` | int | 5400 | audience size context |
| `campaign_id` | string FK | `CMP-01` | links to campaigns |
| `creator_id` / `influencer_id` | string FK | `INF-7` | links to creators |
| `spend` | float | 150.00 | promotion/ad budget (else 0) |
| `revenue` | float | 900.00 | attribuale revenue (else 0) |

### 9.2 Data types & schema discipline

- **Dates** → `datetime64[ns]`, kept in UTC.
- **Counts** → `int64` (cast after cleaning), never floats for counts.
- **Money** → `float64` with 2-decimals; **never** stored as strings.
- **Categoricals** → `string` / `category` after mapping.
- **Text** → `string` (object).

### 9.3 Data source

- Sample file committed: [data/raw_data/social_engagement_raw.csv](../data/raw_data/social_engagement_raw.csv).
- Real-world option: export CSV from platform insights (Meta Business Suite, X Analytics, YouTube Analytics CSV), Kaggle social datasets, or generate synthetic distinct stable demo (generator script).
- Optional REST: pull public metrics (e.g., from a mock or a public dataset via `requests`).

### 9.4 Data cleaning checklist

- [ ] Column rename to snake_case / consistent case.
- [ ] Trim whitespace on all string columns.
- [ ] Parse dates; mark invalid dates.
- [ ] Coerce numerics (`pd.to_numeric(errors='coerce')`).
- [ ] Normalize platform names (null overlaps mapped).
- [ ] Enforce posting rules (there shouldn't be posts before 1900, no future timestamps unless flagged).

### 9.5 Missing values

| Strategy | Where |
|---|---|
| `fillna(0)` | counts/metrics (0 meaning no action, logical) |
| `fillna(median)` | numeric KPIs for model features |
| `fillna(mode/“Unknown”)` | categorical |
| Drop rows | only if the row lacks any measurable value |

### 9.6 Duplicates

- Identify with `df.duplicated(subset=['post_id','platform','post_date'])`.
- Keep first, drop rest.
- Rare legitimate duplicates (multi-hashtag split) — create explicit distinct handling.

### 9.7 Outliers

- Review with box plots / IQR.
- **Not automatic removal** — flag and cap extreme, e.g., `clip(lower, upper)`, note as voodoo vs. store both (raw + capped) in separate columns.

### 9.8 Normalization / Standardization

- For **distance-based ML** (KNN, SVM, regression with regularization) apply `StandardScaler`.
- For **tree-based** models (Random Forest, Gradient Boost) scaling unnecessary.
- Store scaled source only inside ML pipeline (never overwrite original).

### 9.9 Feature engineering

| Engineered feature | How |
|---|---|
| `engagement_count` | `likes + comments + shares` |
| `engagement_rate %` | `engagement_count / reach * 100` |
| `reach_rate %` | `impressions` derived |
| `ctr %` | `clicks / impressions * 100` |
| `hashtag_count` | split + count |
| `post_hour`, `post_day`, `post_week`, `is_weekend` | derive from timestamp |
| `follower_growth_pct` | group by platform, `pct_change()` |
| `sentiment_compound` / `sentiment_label` | NLP step |
| `content_len` | caption length |
| `target_popularity` | `engagement_rate > median` → 1/0 |
| `target_campaign_success` | revenue >= threshold → 1/0 |

---

## 10. Database Design

### 10.1 Tables

| Table | Role | Key columns |
|---|---|---|
| `dim_date` | Calendar dimension | `date_key PK`, year, month, dm, day, weekday, is_weekend, quarter |
| `dim_platform` | Platform dimensions | `platform_id PK`, name, category |
| `dim_content` | Per-post dimensions | `post_id PK`, title, content_type, caption, hashtags, url |
| `dim_campaign` | Campaign dimension | `campaign_id PK`, name, start_date, end_date, budget, channel |
| `dim_influencer` | Creator dim | `influencer_id PK`, name, platform_tier, followers, niche |
| `fact_engagement` | The transactional fact | `engagement_id PK`, date_key FK, platform_id FK, content_id FK, campaign_id FK, influencer_id FK, likes, comments, shares, reach, impressions, clicks, spend, revenue, **predicted_engagement** |
| `dim_sentiment` (optional) | sentiment store | `content_id`, compound, label, top_keywords |

### 10.2 Keys

- **Primary keys**: unique identifiers noted above.
- **Foreign keys**: fact → dimension references, enforcing referential integrity.

### 10.3 ER Diagram (ASCII)

```text
┌──────────────┐        ┌──────────────┐
│  dim_date    │        │ dim_platform │
│  PK date_key │        │ PK platform_ │──────┐
└──────┬───────┘        └──────┬───────┘      │
       │                       │              │
       │ FK                     │ FK            │
       │                       │              │
       ├──────────┌───────────────────────────┤
       │          │        fact_engagement        │
       │          │  PK post_id                 │
       │          │  FK date_key               │
       │          │  FK platform_id             │
       │          │  FK campaign_id            │
       │          │  FK influencer_id          │
       │          │  metrics (likes, comments,  │
       │          │   reach, spend, revenue..)  │
       │          └────┬──────────┬─────────────┘
       │        ┌──────┘         └──────┐
       │        │ FK layer dim          │ FK
       ▼        ▼                       ▼
┌──────────────┐              ┌───────────────┐
│ dim_campaign │              │ dim_influencer│
│ PK campaign_ │              │ PK influencer_│
└──────────────┘              └───────────────┘
```

### 10.4 Star Schema vs Snowflake

- **Star schema** (used here): single fact table connected directly to denormalized dimensions → good performance, easy Power BI model.
- **Snowflake**: normalize dims (platform→company) → saves space, but queries need more joins.

**Recommendation:** Star for this project (simple, performant, portfolio-standard).

---

## 11. Data Pipeline

```text
┌─────────────────────────────────────────────────────┐
│ 1 RAW DATA     CSV / Excel / API-via-requests       │
│                                                        │
│ 2 Cleaning   (types, nulls, dedupe, outliers, logging)│
│                                                        │
│ 3 Transformation  (reshape, dates, joins, naming)      │
│                                                        │
│ 4 Feature Engineering (engagement rate, ctr, hour...)   │
│                                                        │
│ 5 Sentiment Analysis  (VADER/TextBlob → compound/label) │
│                                                        │
│ 6 Prediction (ML: engagement/campaign; forecasting)     │
│                                                        │
│ 7 Export (processed CSVs + SQL inserts + metrics json) │
│                                                        │
│ 8 Power BI model (relationships + Power Query)          │
│                                                        │
│ 9 Dashboard (7 pages + DAX + slicers/drill)             │
└─────────────────────────────────────────────────────┘
```

Orchestrator: [scripts/run_pipeline.py](../scripts/run_pipeline.py) runs steps 1–7 sequentially:

```bash
python scripts/run_pipeline.py
```

Each stage writes to its own output so a failure is localized and re-runnable.

---

## 12. Python Workflow

1. **Data Collection** → `scripts/ingestion/load_data.py` (reads CSV/Excel from `data/raw_data`, optional `requests` API).
2. **Cleaning** → `scripts/preprocessing/clean_data.py` (schema validation, types, dedupe).
3. **EDA** → notebooks (`notebooks/*.ipynb`) using pandas + seaborn (distributions, outliers, correlations).
4. **Feature Engineering** → `scripts/feature_engineering/build_features.py`.
5. **Visualization** → matplotlib/seaborn in notebooks; also captures in `reports/`.
6. **Sentiment Analysis** → `scripts/nlp/sentiment.py`.
7. **Forecasting** → statsmodels/Prophet daily engagement series.
8. **ML** → `scripts/ml/train_models.py` (train, evaluate, persist artifacts).
9. **Export CSV** → `data/processed_data/*.csv`.
10. **Power BI Import** → point Power Query to processed CSVs; model + DAX + visuals.

---

## 13. Machine Learning

### 13.1 Models recommended

| Task | Target | Type | Baseline models | Metric |
|---|---|---|---|---|
| Engagement prediction | `engagement_count` (or `engagement_rate`) | Regression | Linear, RandomForest, GradientBoost (XGBoost optional) | MAE, RMSE, R² |
| Follower growth prediction | `follower_growth_pct` next week | Regression/time series | Prophet, Linear, RF | MAE, RMSE, MAPE |
| Campaign success prediction | `campaSuccess` flag | Classification | Logistic, RF, GradientBoost | Accuracy, Precision, Recall, F1, ROC-AUC |
| Content popularity prediction | `popular` (engagement_rate >threshold) | Classification | same as above | same metrics |
| Trend detection | anomaly/trend flag | Unsupervised | IsolationForest; or rolling-window | precision@k (visual) |

### 13.2 Training / Testing

- **Split**: 80/20 stratified (classification) or time-based (forecast).
- **CV**: `cross_validate` with 5 folds for stability.
- **Pipeline**: `StandardScaler → {model}` to avoid leakage.

```python
from sklearn.model_selection import train_test_split
from sklearn.ensemble import RandomForestClassifier
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import StandardScaler

X = features.drop(columns=['target_popularity'])
y = features['target_popularity']
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42, stratify=y)

pipe = Pipeline([
    ('scale', StandardScaler()),
    ('model', RandomForestClassifier(n_estimators=200, max_depth=8, random_state=42)),
])
pipe.fit(X_train, y_train)
```

### 13.3 Evaluation metrics explained

- **Accuracy**: % correct — flawed/dominant class; **use with Balanced Accuracy too**.
- **Confusion Matrix**: TP/FP/FN/TN grid.
- **Precision = TP/(TP+FP)** — of those predicted positive, how many were right; cost of false alarms.
- **Recall = TP/(TP+FN)** — of all real positives, how many were found; cost of missing.
- **F1 = 2·P·R/(P+R)** — balance precision/recall.
- **ROC-AUC** — trade-off across thresholds; 0.5 random, 1.0 perfect.
- **Regression**: `R²`, `MAE`, `RMSE`.

```python
from sklearn.metrics import classification_report, confusion_matrix, roc_auc_score
print(classification_report(y_test, y_pred))
print(confusion_matrix(y_test, y_pred))
print("ROC-AUC:", roc_auc_score(y_test, pipe.predict_proba(X_test)[:,1]))
```

Model outputs go to `reports/model_metrics.json` for the Power BI AI page.

---

## 14. NLP Module

| Task | Approach | Output |
|---|---|---|
| **Sentiment** | VADER (social-optimized) ± TextBlob polarity | `compound [-1,1]`, label {positive, neutral, negative} |
| **Keyword extraction** | N-grams + TF-IDF, stopword removal | top-10 words per segment |
| **Hashtag analysis** | hashtag parsing + count/frequency, networks | tag frequency table |
| **Emotion detection** | NRC lexicon + scoring | emotion groups (joy, anger…) and driver content |
| **Topic modeling** | LDA (sklearn) | 5–10 topic-word distributions → topic name |

### Minimal sentiment module (VADER)

```python
from vaderSentiment.vaderSentiment import SentimentIntensityAnalyzer
analyser = SentimentIntensityAnalyzer()
def sentiment_score(text):
    return analyser.polarity_scores(text)['compound']

def sentiment_label(score: float) -> str:
    if score >= 0.05: return 'positive'
    if score <= -0.05: return 'negative'
    return 'neutral'
```

Implementation: [scripts/nlp/sentiment.py](../scripts/nlp/sentiment.py).

---

# PART B — POWER BI & REPORTING

---

## 15. Power BI Planning

### 15.1 Page plan (wireframe)

| Page | Name | Purpose | Key visuals |
|---|---|---|---|
| P1 | **Executive** | top-line health | KPI cards, trend line, platform bar, slicers |
| P2 | **Engagement** | engagement rate deep-dive | scatter, ribbon, matrix, small multiples |
| P3 | **Audience** | follower + audience insights | map, area line, donut, growth trend |
| P4 | **Campaign** | campaign & ROI | tree, waterfall, stacked bars |
| P5 | **Content** | post-level performance | treemap, matrix, drill-through to posts |
| P6 | **AI** | ML/NLP results | sentiment donut, word cloud (Python), metrics, forecast | |
| P7 | **Forecast** | prediction vs actual | line + confidence band, DAX forecast |

Detailed dimensions and visuals per page live in:
- [powerbi-wireframe-spec.md](./powerbi-wireframe-spec.md)
- [pbix-page-build-checklist.md](./pbix-page-build-checklist.md)

### 15.2 Interaction plan
- Slicers top-left: **date**, **platform**, **campaign**, **content type**, **sentiment**.
- Drill-through from page 5 → P5b post detail.
- Tooltips: time-series tooltip on trend lines.
- Bookmarks: Summary↔Detail toggles; AI-recommendation toggle.

---

## 16. Power BI Visualization Techniques

| Visual | Recommended use | When to avoid |
|---|---|---|
| **Card / KPI** | single key metric | using for duplicating bar total |
| **Bar chart** | platform/category comparisons | long/infinite categories → use treemap |
| **Pie/Donut** | showcase share of total | more than 5–6 slices |
| **Treemap** | many categories, size-vars | heavily used — good for hashtags |, content |
| **Heatmap matrix** | platform × content_type engagement | — |
| **Map** | geo audience location | if no real geo → use table |
| **Line** | trends over time | few & clear series |
| **Ribbon** | ranked trends, focus | decorative |
| **Scatter** | reach vs engagement correlation | label sparse |
| **Waterfall** | variance decomposition (spend→ROI) | |
| **Gauge** | KPI vs target | |
| **Decomposition tree** | drill into reasons of variance | |
| **Key Influencers** | drivers of high engagement | |
| **Bookmarks/Buttons** | navigation/ toggles | overengineering |
| **Drill-through** | detail pages | UX |

Also: **Slicers** (kana), **Tooltips** (hover), **Report page tooltip**.

---

## 17. Power Query (M)

Load from CSV / folder / SQL, then:

| Operation | Purpose | Example expression |
|---|---|---|
| **Type setting** | dates, counts | `#"Changed type" = Table.TransformColumnTypes(...)` |
| **Null handling** | replace / remove | `Table.ReplaceValue` or `Table.RemoveRowsWithErrors` |
| **Merge** | join tables | `Table.NestedJoin`, `Table.ExpandTableColumn` |
| **Append** | stack files/sheets | `Table.Combine` |
| **Pivot** | wide-format | `Table.Pivot` |
| **Unpivot** | long format for metrics | `Table.UnpivotOtherColumns` |
| **Grouping** | aggregates | `Table.Group` |
| **Custom column** | M computed | `each [likes]+[comments]+[shares]` |

Sample M:

```m
let
    Source = Csv.Document(File.Contents("processed_data.csv"),[Delimiter=",", Encoding=65001]),
    ...
    #"Pivot metrics" = Table.Pivot(..., value = List.Sum)
in #"Pivot metrics"
```

---

## 18. DAX Measures

### 18.1 Core measures

```dax
Total Likes        = SUM('fact_engagement'[likes])
Total Comments     = SUM('fact_engagement'[comments])
Total Shares       = SUM('fact_engagement'[shares])
Total Followers    = SUM('fact_engagement'[followers])
Total Engagement   = SUM('fact_engagement'[likes]) + SUM('fact_engagement'[comments]) + SUM('fact_engagement'[shares])
Engagement Rate %  = DIVIDE([Total Engagement], SUM('fact_engagement'[reach]), 0) * 100
Follower Growth %  = DIVIDE(SUM('fact_engagement'[follower_growth]), SUM('fact_engagement'[followers]), 0) * 100
CTR %              = DIVIDE(SUM('fact_engagement'[clicks]), SUM('fact_engagement'[impressions]), 0) * 100
ROI %              = DIVIDE(SUM('fact_engagement'[revenue]) - SUM('fact_engagement'[spend]), SUM('fact_engagement'[spend]), 0) * 100
Avg Reach          = AVERAGE('fact_engagement'[reach])
Avg Impressions    = AVERAGE('fact_engagement'[impressions])
Campaign Success % = DIVIDE(COUNTROWS(FILTER('fact_engagement', [popularity_flag]=1)), COUNTROWS('fact_engagement'), 0)
```

### 18.2 Time intelligence

```dax
Previous Month Likes = CALCULATE(Total Likes, PREVIOUSMONTH('Date'[Date]))
MoM %               = DIVIDE(Total Likes - [Previous Month Likes], [Previous Month Likes])
Running Total       = CALCULATE(Total Likes, FILTER(ALL('Date'[Date]), 'Date'[Date] <= MAX('Date'[Date])))
Moving Average   N  = CALCULATE(AVERAGE(...), DATESINPERIOD('Date'[Date], MAX('Date'[Date]), -N, DAY))
```

### 18.3 Ranking

```dax
Top Creator = TOPN(1,'dim_influencer',TotalStep) -- per visual
Ranking = RANKX(ALL('dim_influencer'[name]), [Engagement Rate %], , DESC)
```

### 18.4 Scorecards / dynamic

```dax
KPI Status = SWITCH(TRUE(), [Engagement Rate %] >= 0.05,"▲ Good", [Engagement Rate %] >= 0.02,"◆ Okay","▼ Low")
```

Full DAX library: 
- [core_measures.dax](../powerbi/dax_library/core_measures.dax)
- [advanced_measures.dax](../powerbi/dax_library/advanced_measures.dax)
- [dax-measure-catalog.md](./dax-measure-catalog.md)

---

PART C — DELIVERY

---

## 19. GitHub Workflow

### 19.1 Repository setup

```bash
# created in-place
git init
git add .
git commit -m "feat: scaffold project structure"
git branch -M main
git remote add origin https://github.com/<you>/<repo>.git
git push -u origin main
```

Remote: `Sania-2520/Social-Media-Engagement-Tracker` (main).

### 19.2 Commit strategy

- Atomic commits per logical unit: `feat:`, `fix:`, `docs:`, `chore:`.
- Never commit: `.env`, secrets, big data dumps (gated by `.gitignore`).

### 19.3 Branching

```bash
git checkout -b feature/engagement-page
# ... work
git push -u origin feature/engagement-page   # open PR to main
```

Small project → keep branch+PR practice demonstrated (#2).

### 19.4 Documentation & portfolio

- `README.md` as entry: badges, screenshots, quickstart, live demo link (Power BI Service), TOC.
- `documentation/` holds this guide + catalogs.
- Add `docs/DEPLOY img` etc.

---

## 20. Resume Points (ATS-friendly)

Powered bullets (use 3–5):

- **“Built an end-to-end social media analytics pipeline (Python: pandas, NumPy) ingesting CSV/Excel into cleaned, feature-engineered tables (10k+ records / 15+ columns).”**
- **“Designed a star-schema data model (SQL + Power BI) linking fact_engagement to 5 dimensions; enabled drill-through, calculated KPIs (engagement rate, CTR, ROI) via DAX.”**
- **“Implemented NLP sentiment analysis (VADER/TextBlob): classified 10k+ captions as positive/neutral/negative and produced word clouds and hashtag intelligence.”**
- **“Trained RandomForest/GBT models to predict engagement and campaign success achieving [R² / F1 / AUC] using scikit-learn pipelines and cross-validation.”**
- **“Created a 7-page interactive Power BI dashboard with slicers, bookmarks, drill-through and dynamic DAX measures used to identify top creators, timings & content.”**
- **“Forecast follower growth with Prophet/statsmodels (MAPE ~[x]%) and exposed variance vs actuals in BI.”**
- **“Automated pipeline runs (`run_pipeline.py`) with idempotent stages; metrics serialised as `reports/metrics.json` consumed by the boards.”**
- **“Authored 10+ technical docs (testing, design, ERD, deployment) incl. a 40+ project guide & interview Q&A (150+ questions).”**

Template with metrics placeholders is in [resume-ats-bullets.md](./resume-ats-bullets.md).

---

## 21. Interview Preparation

Two dedicated question banks ship with the repo (with concise model answers):
- [interview-qa-bank.md](./interview-qa-bank.md) — 40 high-impact Q&As for project-based interviews.
- [interview-question-bank-full.md](./interview-question-bank-full.md) — the complete list below.

### A) 50 Power BI Questions
1. What is Power BI and its architecture?
2. Power BI Desktop vs Service?
3. Import vs DirectQuery?
4. What is Power Query?
5. What is query folding?
6. What is DAX?
7. Measure vs calculated column?
8. Row context vs filter context?
9. What does CALCULATE do?
10. ALL vs ALLSELECTED?
11. USERELATIONSHIP use case?
12. TREATAS use case?
13. Star schema vs snowflake?
14. What is cardinality?
15. Single vs both filter direction?
16. Why is a date table required?
17. How to build a YTD measure?
18. How to build a moving average?
19. How to rank with RANKX?
20. How to create dynamic titles?
21. What are bookmarks?
22. What is drill-through?
23. What are tooltip pages?
24. What are sync slicers?
25. What is a decomposition tree?
26. What is a key influencers visual?
27. How to optimize report performance?
28. How to reduce model size?
29. What is incremental refresh?
30. What is a composite model?
31. What are dataflows?
32. How does a gateway work?
33. What is RLS (row-level security)?
34. Dynamic RLS approach?
35. What is object-level security?
36. How to handle many-to-many?
37. How to test measure correctness?
38. Why hide technical columns?
39. How to create a what-if parameter?
40. How to format KPI cards effectively?
41. How to troubleshoot blank visuals?
42. How to manage DAX measure folders?
43. How to use Performance Analyzer?
44. What is Auto Date/Time and why disable it?
45. How to publish and share reports?
46. How to deploy to Power BI Service?
47. How to schedule refresh?
48. How to monitor usage metrics?
49. How to version PBIX changes?
50. What are top Power BI project pitfalls?

### B) 50 Python Questions
1. List vs tuple?
2. Dict vs set?
3. What are generators?
4. What is a list comprehension?
5. What is a lambda?
6. map/filter/reduce basics?
7. Deep vs shallow copy?
8. What is a virtual environment?
9. What is pip and requirements.txt?
10. Error handling best practices?
11. What is a pandas DataFrame?
12. merge vs join in pandas?
13. groupby use case?
14. pivot vs pivot_table?
15. Handling missing values?
16. Detecting duplicates?
17. Type conversions in pandas?
18. Vectorization benefits?
19. NumPy broadcasting?
20. Why random_state in ML?
21. train_test_split importance?
22. Cross-validation basics?
23. Bias vs variance?
24. Overfitting vs underfitting?
25. Feature scaling methods?
26. One-hot encoding?
27. Label encoding issues?
28. Regression vs classification?
29. MAE vs RMSE?
30. Precision vs recall?
31. F1-score meaning?
32. ROC-AUC meaning?
33. Confusion matrix interpretation?
34. GridSearchCV vs RandomizedSearchCV?
35. Pipeline API in sklearn?
36. ColumnTransformer purpose?
37. Imbalanced classes handling?
38. Time-series split strategy?
39. What is Prophet?
40. ARIMA vs Prophet?
41. NLP preprocessing steps?
42. Tokenization and lemmatization?
43. TF-IDF intuition?
44. Sentiment analysis approaches?
45. API calls with requests?
46. Logging strategy for scripts?
47. Unit testing basics in Python?
48. joblib usage?
49. Script vs notebook in production?
50. How to productionize an ML workflow?

### C) 30 SQL Questions
1. Primary key vs unique key?
2. Foreign key purpose?
3. INNER vs LEFT JOIN?
4. WHERE vs HAVING?
5. UNION vs UNION ALL?
6. GROUP BY rules?
7. What is normalization?
8. 1NF / 2NF / 3NF?
9. What is denormalization?
10. What is indexing?
11. Clustered vs nonclustered index?
12. What is a CTE?
13. Window function basics?
14. ROW_NUMBER vs RANK?
15. PARTITION BY usage?
16. Subquery types?
17. Correlated subquery?
18. Transactions and ACID?
19. What is a view?
20. Stored procedure use cases?
21. NULL handling patterns?
22. COALESCE vs ISNULL?
23. How to remove duplicates?
24. Merge statement use?
25. Query optimization basics?
26. Execution plan reading?
27. Fact vs dimension table?
28. Slowly changing dimensions?
29. Incremental load strategy?
30. Star schema benefits?

### D) 30 Data Analytics Questions
1. What is a KPI?
2. Metric vs dimension?
3. Engagement rate definition?
4. CTR definition?
5. ROI definition?
6. Correlation vs causation?
7. What is cohort analysis?
8. Retention vs churn?
9. What is funnel analysis?
10. A/B testing basics?
11. p-value interpretation?
12. Confidence interval basics?
13. Outlier handling?
14. Missing data strategies?
15. Sampling bias?
16. Leading vs lagging indicators?
17. Time-series seasonality?
18. Trend vs noise?
19. How to benchmark campaigns?
20. How to prioritize metrics?
21. Data storytelling principles?
22. Dashboard design principles?
23. How to validate source data?
24. How to detect anomalies?
25. Attribution model basics?
26. Segment analysis approach?
27. How to report uncertainty?
28. Executive summary structure?
29. Actionability in analytics?
30. Common analytics mistakes?

### E) 20 ML Questions
1. Supervised vs unsupervised learning?
2. Regression vs classification?
3. What is feature engineering?
4. What is data leakage?
5. What is regularization?
6. L1 vs L2 regularization?
7. What is cross-validation?
8. What is class imbalance?
9. Precision–recall tradeoff?
10. ROC curve interpretation?
11. Model explainability methods?
12. Feature importance vs SHAP?
13. Bias–variance trade-off?
14. Hyperparameter tuning strategy?
15. Ensemble learning basics?
16. Bagging vs boosting?
17. Drift (data/model/concept drift)?
18. Time-series forecasting metrics?
19. Deployment concerns for ML?
20. Monitoring and retraining triggers?

---

## 22. Six-Week Project Timeline

### Week 1 — Foundations
| Day | Task |
|---|---|
| D1 | ✔ install stack (Python, VS Code, PBI, Git) |
| D2 | ✔ repo init, git flows, folder structure |
| D3 | ✔ load sample data into Jupyter; inspect schema |
| D4 | ✔ basic pandas: describe(), dtype, head() |
| D5 | ✔ EDA-v1: distribution plots (parent, color) |
| D6 | ✔ Draft problem statement & scope |
| D7 | ✔ Clean first pass + write up notes in Jupyter |

### Week 2 — Cleaning & Features
| D8 | nulls/dupes/edge-case handling |
| D9 | date feature extraction (hour, day, weekend) |
| D10 | engagement rate & derived features module |
| D11 | write clean_data.py + tests |
| D12 | write feature_engineering.py + tests |
| D13 | exploratory chart: platform×content heatmap |
| D14 | review + commit; demo mini-chart |

### Week 3 — NLP + SQL
| D15 | NLTK setup; tokenize/stopwords |
| D16 | VADER + TextBlob sentiment module |
| D17 | add sentiment columns to featu outputs |
| D18 | SQL schema (schema.sql) |
| D19 | seed script + load to SQL Server (or CSV) |
| D20 | build SQL tables (star schema) via script |
| D21 | write ERD + relationship doc |

### Week 4 — ML
| D22 | baseline: linear regression on engagement |
| D23 | RandomForest + pipeline |
| D24 | classification: campaign success & content popularity |
| D25 | evaluation: confusion, ROC-AUC, ranking |
| D26 | Prophet forecast on daily engagement |
| D27 | save models.joblib + metrics.json |
| D28 | model report + checkpoint commit |

### Week 5 — Power BI
| D29 | import processed CSVs into PBI, build calendar |
| D30 | create star-schema relationships |
| D31 | core DAX measures + format |
| D32 | page 1–2 (executive, engagement) |
| D33 | page 3–4 (audience, campaign) |
| D34 | page 5–6 (content, AI) + tooltips |
| D35 | page 7 forecast + bookmarks + drill fingerprint |

### Week 6 — Polish & Package
| D36 | review DAX-performance; fix glaring issues |
| D37 | final EDA enrichment for AI page |
| D38 | add assets/screenshots to README |
| D39 | final commit as v1.0 clean tag |
| D40 | write final docs (this guide refreshed) |
| D41 | demo script/presentation draft (5-min, 15-min) |
| D42 | interview-prep session (own Q&A) |

---

## 23. Deliverables Checklist

- [ ] Raw + sample data files in `data/raw_data`
- [ ] `requirements.txt` installs clean
- [ ] `scripts/run_pipeline.py` runs end-to-end
- [ ] Cleaned data → `cleaned_data/`
- [ ] Processed features → `processed_data/`
- [ ] `models/*.joblib` and metrics JSON
- [ ] `sql/schema.sql` + `sql/seed_sample_data.sql`
- [ ] SQL warehouse built (or CSV fallback)
- [ ] Power BI dashboard 7 pages working
- [ ] `powerbi/dax_library` committed
- [ ] README with badges, screenshots, quickstart
- [ ] `documentation/` (master guide, wireframe, catalogue, checklist)
- [ ] Resume ATS bullets + interview prep accessible
- [ ] Demo video link & screenshots
- [ ] Git history clean & pushed

---

## 24. Future Enhancements

| Enhancement | Approach |
|---|---|
| **Real-time dashboard** | Power BI streaming datasets + incremental refresh |
| **API integration** | Use official APIs (Instagram Graph, X, LinkedIn/YouTube) via connectors |
| **Azure deployment** | Azure Data Factory, Azure SQL, Power BI Service with RLS |
| **Streamlit companion** | same model outputs in lightweight web app (repo separate) |
| **Cloud database** | Azure SQL / BigQuery / Snowflake |
| **Power BI Service** | PUBLISH + dashboards + weekly refresh schedules |
| **Automation** | Scheduled Python (GitHub Actions cron / Azure Pipelines) + alerts for anomalies |

---

## 25. Resources

### Courses
- **DataCamp** — Data Scientist with Python; Power BI track; SQL fundamentals
- **Data Engineering** — Azure Data Factory / Microsoft Learn DP-203 (Azure data engineering)
- **Power BI PL-300** — Microsoft Learn (exam-prep path)

### YouTube channels
- **Guy in a Cube** (Power BI)
- **Alex The Analyst** (data science projects & interviews)
- **Luke Barousse** (portfolio projects)
- **Ken Jijim** (Python education)
- **Dataiku / Cosine** — stay relevant

### Documentation
- pandas.pydata.org · scikit-learn.org · nltk.org/vader docs
- Microsoft Power BI docs / DAX reference

### GitHub repos of inspiration
- `zsef123/...`; see GitHub search: “social media analytics power bi”, “engagement prediction kaggle”
- Our own repo as working example

### Kaggle datasets
- “Social Media Influencers”, “100k Tweets & Engagement”, “Generic Social Media Analytics”
- Random well-known social analytics datasets

### Books
- *Data Science for Business* (field sales, Azure) 
- *The Lean Startup* (for modeling of *Outcome*, applicable)
- *SQL Cookbook* (O'Reilly)

### Blogs
- Towards Data Science, Analytics Vidhya, Power BI community forums.

---

## 26. Final Learning Roadmap (Beginner → Advanced)

### Phase 0 (Days 1–3): foundations
- Git + GitHub, VS Code, Python baseline (lists, dicts, functions).
- Install working environment then see “Hello pandas”.

### Phase 1 (Days 4–14): Data analysis
- pandas read/filter/group/plot; clean real-ish messy data; `describe`, `value_counts`.
- Exercises: daily-engaged social data segmentation.
- Become comfortable with EDA storytelling before BI.

### Phase 2 (Days 15–28): BI + SQL + NLP
- Power BI basics → star schema → DAX measures & merges.
-  SQL: SELECT, JOIN, GROUP BY, window functions.
- NLP: tokenization → sentiment (VADER) → Tagcloud/wordcloud; explain *why* lexical-based.

### Phase 3 (Days 29–42): ML + forecasting + Python predictive
- scikit-learn regression & classification; metrics; CV; RandomForest/GBT vs linear.
- Prophet/statsmodels forecasting →  estimate daily engagement.
- Learn to relate to BI page “Forecast” — a story conclusion.

### Phase 4 (Days 43–56): polish & portfolio
- Perfect DAX + data model performance; conditional formatting.
- Screenshots, README, story for interviews.
- Practice shooting 3-min walkthrough, answer 20 top questions.

### Phase 5 (beyond): advanced elotechnology
- Cloud (Azure/BigQuery), Spark/Databricks for scale, MLOps (DVC), deep learning (BERT for sentiment) if comfortable.

---

## Final Implementation Order (practical)

1. **Run SQL** schema + seed (or use CSV fallback).
2. **Run `python scripts/run_pipeline.py`** → processed tables + metrics.
3. **Power BI**: import tables → build calendar → star relationships.
4. **DAX**: import measure pack, add measure-needed visuals.
5. **Build pages** from [pbix-page-build-checklist.md](./pbix-page-build-checklist.md).
6. **Screenshots**: capture each page cleanly to `assets/`.
7. **Final polish**: README, docs, presentation, resume bullets.
8. **Push** to GitHub; update README embeds; record demo; share.

---

*End of master project guide. Companion docs are in `documentation/`.*