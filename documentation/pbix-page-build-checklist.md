# PBIX Page Build Checklist (Execution Guide)

Use this as a strict implementation checklist while building the `.pbix`.

---

## 0) Model Setup (Before Visuals)
- [ ] Import curated file: `data/processed_data/social_engagement_predictions.csv`
- [ ] Create/Import dimension tables (Date/Platform/Campaign/Content/Influencer)
- [ ] Apply relationships from [powerbi-relationship-mapping.md](./powerbi-relationship-mapping.md)
- [ ] Create `DimDate` and `Measure Table` from [date-and-measure-table-template.dax](../powerbi/templates/date-and-measure-table-template.dax)
- [ ] Mark `DimDate` as Date Table
- [ ] Add core measures from `core_measures.dax`
- [ ] Add advanced measures from `advanced_measures.dax`
- [ ] Validate 5 KPIs in a scratch page before styling

---

## 1) Page: Executive Dashboard
- [ ] Add KPI cards: Total Engagement, Engagement Rate %, ROI %, Campaign Success Rate %, Total Reach
- [ ] Add trend line: Engagement over Date
- [ ] Add donut: Engagement by Platform
- [ ] Add bar: Top Campaigns by Engagement
- [ ] Add dynamic title with selected Date/Platform
- [ ] Add insight text box (Top Platform, Top Campaign)

---

## 2) Page: Engagement Dashboard
- [ ] Add stacked columns: Likes/Comments/Shares by Week
- [ ] Add heatmap matrix: Day Name vs Posting Hour (Engagement Total)
- [ ] Add scatter: Reach vs Engagement Rate (Legend: Content Type)
- [ ] Add running total line (`Running Engagement`)
- [ ] Add moving averages (7D and 30D)

---

## 3) Page: Audience Dashboard
- [ ] Add line: Follower Net Growth over time
- [ ] Add card: Follower Growth %
- [ ] Add decomposition tree: drivers of engagement/follower growth
- [ ] Add optional geo map if country/city fields available

---

## 4) Page: Campaign Dashboard
- [ ] Add waterfall: Spend to Revenue contribution
- [ ] Add bar: Campaign ROI %
- [ ] Add rank table: Campaign Rank by ROI
- [ ] Add funnel: Impressions -> Clicks -> Engagement
- [ ] Add slicer: Campaign name/objective

---

## 5) Page: Content Dashboard
- [ ] Add treemap: Engagement by Content Type / Topic
- [ ] Add scatter: Caption Length vs Engagement
- [ ] Add table: Top Posts (with drill-through enabled)
- [ ] Add platform/content filters

---

## 6) Page: AI Dashboard
- [ ] Add line: Actual vs Predicted Engagement
- [ ] Add cards: Forecast Accuracy %, Forecast Error %
- [ ] Add key influencers visual for Engagement drivers
- [ ] Add recommendation panel (manual text + KPI-driven statements)

---

## 7) Page: Forecast Dashboard
- [ ] Add forecast line chart (30/60/90 horizon)
- [ ] Add confidence band visuals
- [ ] Add scenario slicer (Base/Best/Worst; disconnected table optional)
- [ ] Add risk flags for low-confidence periods

---

## 8) Interactivity & UX
- [ ] Global slicers on all pages: Date, Platform, Campaign, Content Type
- [ ] Sync slicers enabled where needed
- [ ] Drill-through pages: Post Detail, Campaign Detail
- [ ] Custom tooltip pages enabled
- [ ] Bookmark for "Executive View" and "Analyst View"

---

## 9) QA Checklist
- [ ] Totals match source data for at least 10 sampled records
- [ ] No broken relationships
- [ ] No blank visuals under default filters
- [ ] No divide-by-zero artifacts
- [ ] Performance analyzer: each visual renders within acceptable time

---

## 10) Final Portfolio Packaging
- [ ] Apply consistent theme, fonts, and color tokens
- [ ] Export dashboard screenshots to `assets/`
- [ ] Save final PBIX in `powerbi/pbix/`
- [ ] Update README with screenshots + insights
- [ ] Add "Business Impact Summary" in project report

