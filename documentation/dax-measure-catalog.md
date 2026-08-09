# DAX Measure Catalog (Portfolio Version)

This catalog maps advanced measures to dashboard pages and intended usage.

## 1) Executive Dashboard
- `Total Engagement`
- `Engagement Rate %`
- `ROI %`
- `Campaign Success Rate %`
- `Top Platform Name`
- `Top Campaign Name`
- `KPI Status Engagement`
- `KPI Status ROI`

## 2) Engagement Dashboard
- `Engagement MTD`, `Engagement QTD`, `Engagement YTD`
- `Engagement DoD %`, `Engagement WoW %`, `Engagement MoM %`, `Engagement YoY %`
- `Moving Avg Engagement 7D`, `Moving Avg Engagement 30D`
- `Running Engagement`
- `Avg Engagement per Post`

## 3) Audience Dashboard
- `Follower Net Growth`
- `Follower Growth %`

## 4) Campaign Dashboard
- `Campaign Rank by ROI`
- `Campaign Share %`
- `CPM`
- `CPE`

## 5) Content / Platform Performance
- `Platform Rank by Engagement`
- `Engagement Share %`

## 6) AI Dashboard
- `Predicted Engagement Total`
- `Forecast Error`
- `Forecast Error %`
- `Forecast Accuracy %`
- `Sentiment-Adjusted Engagement`

## 7) Sentiment Dashboard
- `Positive Posts`, `Neutral Posts`, `Negative Posts`
- `Positive Share %`, `Negative Share %`
- `Avg Sentiment Score`

---

## Implementation Notes
- Use [advanced_measures.dax](../powerbi/dax_library/advanced_measures.dax) for advanced analytics.
- Keep base metrics in [core_measures.dax](../powerbi/dax_library/core_measures.dax).
- Place all measures in a dedicated "Measure Table" in Power BI.
- Ensure `DimDate` is marked as date table before using time intelligence.

