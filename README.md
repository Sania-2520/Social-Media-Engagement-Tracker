# AI-Powered Social Media Engagement Analytics Dashboard

![Python](https://img.shields.io/badge/Python-3.11+-blue)
![Power BI](https://img.shields.io/badge/Power%20BI-Desktop-yellow)
![SQL](https://img.shields.io/badge/SQL-Star%20Schema-informational)
![NLP](https://img.shields.io/badge/NLP-Sentiment%20Analysis-green)
![ML](https://img.shields.io/badge/ML-Forecasting%20%26%20Prediction-orange)
![License](https://img.shields.io/badge/License-MIT-lightgrey)

An end-to-end portfolio project combining Data Engineering, NLP, Machine Learning, SQL warehousing, and Power BI storytelling to analyze and predict social media engagement performance.

---

## Portfolio Positioning
- Final Year Engineering Major Project
- Placement/Internship Data Analyst or BI Portfolio
- Resume Showcase (Power BI + Python + SQL + ML + NLP)
- GitHub Project Demonstrating End-to-End Analytics Engineering

---

## Problem Statement
Social media performance data is fragmented across platforms and difficult to compare consistently. Teams need a unified analytics model to understand engagement drivers, forecast outcomes, and optimize campaign ROI.

## 1) Project Goals
- Consolidate social media data from CSV/Excel/API exports
- Standardize engagement KPIs across platforms
- Generate sentiment and topic insights from captions/comments
- Predict engagement, follower growth, and campaign success
- Deliver executive-ready interactive dashboards in Power BI

## Business Outcomes
- Faster campaign optimization through KPI centralization
- Better resource allocation via predicted engagement
- Improved brand perception tracking via sentiment insights
- Stronger reporting quality for leadership and clients

## 2) High-Level Architecture
```text
Raw Sources (CSV/Excel/API)
          |
          v
 Python Ingestion + Cleaning
          |
          v
 Feature Engineering + NLP + ML
          |
          v
 Curated Analytical Tables (CSV/SQL)
          |
          v
     Power BI Model + DAX
          |
          v
  Executive & Analyst Dashboards
```

## Architecture (Detailed Flow)
```text
[Source Layer]
  CSV / Excel / API Exports
          |
          v
[Data Engineering Layer]
  Ingestion -> Cleaning -> Validation -> Feature Engineering
          |
          +--> NLP (VADER sentiment, keywords)
          |
          +--> ML (engagement prediction, campaign success)
          |
          v
[Storage Layer]
  Curated CSV + SQL Star Schema (Fact + Dimensions)
          |
          v
[Analytics Layer]
  Power BI Model + DAX (core + advanced)
          |
          v
[Consumption Layer]
  Executive Dashboard | Analyst Dashboard | Forecast Dashboard
```

## 3) Folder Structure
```text
AI-Social-Engagement-Analytics/
├── data/
│   ├── raw_data/
│   ├── cleaned_data/
│   ├── processed_data/
│   └── external_data/
├── notebooks/
├── scripts/
│   ├── ingestion/
│   ├── preprocessing/
│   ├── feature_engineering/
│   ├── nlp/
│   ├── ml/
│   └── export/
├── sql/
├── models/
├── powerbi/
│   ├── pbix/
│   ├── templates/
│   └── dax_library/
├── reports/
├── dashboard/
├── documentation/
├── assets/
├── tests/
├── requirements.txt
└── README.md
```

## 4) Setup
### Prerequisites
- Python 3.11+
- Power BI Desktop
- Git

### Install dependencies
```bash
pip install -r requirements.txt
```

### Optional: Download NLTK assets
```bash
python -c "import nltk; nltk.download('punkt'); nltk.download('stopwords')"
```

## 5) Run Pipeline
Put source files in `data/raw_data/`, then run:

```bash
python scripts/run_pipeline.py
```

Outputs are written to:
- `data/cleaned_data/`
- `data/processed_data/`
- `reports/model_metrics.json`

## Sample Data
- Use ready sample file: `data/raw_data/social_engagement_raw.csv`
- Or replace with your own data keeping the same column names

## 6) SQL Model
Use [sql/schema.sql](sql/schema.sql) to create a star-schema warehouse for Power BI.
Use [sql/seed_sample_data.sql](sql/seed_sample_data.sql) to insert portfolio-ready sample records into dimensions and fact tables.

## 7) Power BI Build
1. Load processed CSVs from `data/processed_data/`
2. Build relationships (date, platform, campaign, content, influencer)
3. Add measures from [powerbi/dax_library/core_measures.dax](powerbi/dax_library/core_measures.dax)
4. Add advanced analytics measures from [powerbi/dax_library/advanced_measures.dax](powerbi/dax_library/advanced_measures.dax)
5. Implement page layout from [documentation/powerbi-wireframe-spec.md](documentation/powerbi-wireframe-spec.md)
6. Map measures page-wise using [documentation/dax-measure-catalog.md](documentation/dax-measure-catalog.md)
7. Use Date/Measure table template: [powerbi/templates/date-and-measure-table-template.dax](powerbi/templates/date-and-measure-table-template.dax)
8. Build pages using checklist: [documentation/pbix-page-build-checklist.md](documentation/pbix-page-build-checklist.md)

## 8) Recommended KPIs
- Engagement Rate %
- Follower Growth %
- CTR %
- Campaign Success Rate %
- Sentiment Score
- Predicted Engagement vs Actual

## 9) Portfolio Tips
- Add dashboard screenshots to `assets/`
- Publish a clean PBIX in `powerbi/pbix/`
- Include business insights and recommendations in `reports/`

---

## Screenshots (Add Your Outputs)
Add exported screenshots here after building the PBIX:
- `assets/executive-dashboard.png`
- `assets/engagement-dashboard.png`
- `assets/campaign-dashboard.png`
- `assets/ai-dashboard.png`

---

## Key Documentation
- Master complete blueprint: [documentation/master-project-guide.md](documentation/master-project-guide.md)
- Data model mapping: [documentation/powerbi-relationship-mapping.md](documentation/powerbi-relationship-mapping.md)
- Dashboard wireframe: [documentation/powerbi-wireframe-spec.md](documentation/powerbi-wireframe-spec.md)
- Measure mapping: [documentation/dax-measure-catalog.md](documentation/dax-measure-catalog.md)
- PBIX build checklist: [documentation/pbix-page-build-checklist.md](documentation/pbix-page-build-checklist.md)

---

## Resume & Interview Support
- ATS resume bullets: [documentation/resume-ats-bullets.md](documentation/resume-ats-bullets.md)
- Interview Q&A bank: [documentation/interview-qa-bank.md](documentation/interview-qa-bank.md)
- Full interview question bank: [documentation/interview-question-bank-full.md](documentation/interview-question-bank-full.md)
