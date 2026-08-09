# Power BI Wireframe Specification

## Global Report Design
- Theme: dark-on-light professional palette
- Global slicers: Date, Platform, Campaign, Content Type, Influencer
- Navigation: left vertical page navigator + top KPI strip
- Interactions: drill-through enabled from all major charts

---

## Page 1: Executive Dashboard
### Objective
Instant business status for leadership.

### Visual Layout
1. Top KPI cards: Reach, Impressions, Engagement Rate %, ROI %, Campaign Success Rate %
2. Line chart: Monthly Engagement Trend
3. Donut chart: Engagement by Platform
4. Bar chart: Top 10 Campaigns by Engagement
5. Card/Text: AI Insight Summary (manual or computed)

---

## Page 2: Engagement Dashboard
### Objective
Deep analysis of interactions and post-level performance.

### Visual Layout
1. Stacked column: Likes/Comments/Shares by week
2. Heatmap: Day-of-week vs Posting hour engagement
3. Scatter: Reach vs Engagement Rate (by content type)
4. Table: Top posts with drill-through

---

## Page 3: Audience Dashboard
### Objective
Understand follower growth and audience behavior.

### Visual Layout
1. Line chart: Follower growth over time
2. Map: Engagement by geography (if geo available)
3. Ribbon chart: Platform rank by audience growth
4. Decomposition tree: Drivers of follower growth

---

## Page 4: Campaign Dashboard
### Objective
Measure paid and organic campaign outcomes.

### Visual Layout
1. Waterfall: Spend to Revenue contribution
2. Bar chart: Campaign ROI %
3. Funnel: Impression → Click → Conversion
4. Table: Campaign objective vs result

---

## Page 5: Content Dashboard
### Objective
Identify content formats/topics that perform best.

### Visual Layout
1. Treemap: Engagement by topic/content type
2. Box plot equivalent (custom visual): Engagement distribution by format
3. Scatter: Caption length vs Engagement
4. Hashtag frequency visual + top keyword table

---

## Page 6: AI Dashboard
### Objective
Operationalize ML predictions for business action.

### Visual Layout
1. Line chart: Actual vs Predicted Engagement
2. Gauge: Model Accuracy/F1 snapshot
3. Key Influencers visual: engagement drivers
4. Table: Recommended posting windows/content mix

---

## Page 7: Forecast Dashboard
### Objective
Support planning with forward-looking metrics.

### Visual Layout
1. Forecast line chart (30/60/90 day)
2. Confidence interval area chart
3. Scenario slicer (base/optimistic/conservative)
4. Risk panel: anomaly alerts and low-confidence periods

---

## Drill-through Pages
- Post Detail: full metrics, sentiment, keywords, predicted vs actual
- Campaign Detail: spend timeline, KPI funnel, top posts in campaign
- Influencer Detail: performance trend, category benchmark

---

## Tooltip Strategy
- KPI tooltips include calculation definition
- Trend tooltips include previous-period delta
- Campaign tooltips include ROI, CTR, conversion

---

## Performance Rules
- Keep visuals/page <= 12
- Avoid unnecessary bidirectional relationships
- Use star schema and measure tables
- Hide unused columns from report view

