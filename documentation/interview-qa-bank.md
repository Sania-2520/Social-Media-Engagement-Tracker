# Interview Q&A Bank (Focused, High-Impact)

This pack gives concise model answers for common project-based interviews.

---

## Power BI (15)
1. **Why star schema in Power BI?**  
   It simplifies relationships, improves performance, and makes DAX more predictable.

2. **Measure vs calculated column?**  
   Measures are computed at query time (context-aware); calculated columns are stored row-wise.

3. **Why mark a date table?**  
   It enables reliable time-intelligence functions like YTD/MTD/YoY.

4. **How did you optimize report performance?**  
   Star schema, hidden technical columns, single-direction filters, and lean visuals per page.

5. **What is context in DAX?**  
   Filter context defines aggregation scope; row context evaluates expressions per row.

6. **How did you handle divide-by-zero?**  
   Used `DIVIDE(numerator, denominator, 0)` instead of `/`.

7. **How did you compare current vs previous periods?**  
   Used `DATEADD` measures for DoD/WoW/MoM/YoY deltas.

8. **How did you create rolling trends?**  
   `DATESINPERIOD` with `AVERAGEX` for 7-day and 30-day moving averages.

9. **How did you rank top campaigns/platforms?**  
   Used `RANKX(ALLSELECTED(...), [Measure], , DESC, DENSE)`.

10. **What drill-throughs were implemented?**  
    Post-level and campaign-level detail pages.

11. **How do slicers affect relationships?**  
    Filters propagate through defined relationships; single-direction avoids ambiguity.

12. **Why a dedicated measure table?**  
    Better model governance, cleaner field list, easier maintenance.

13. **How was forecast quality shown in BI?**  
    Predicted vs actual, forecast error %, and forecast accuracy % measures.

14. **How did you support executive storytelling?**  
    KPI cards + trend + contribution visuals + insights panel on first page.

15. **What are key risks in Power BI models?**  
    Many-to-many overuse, bidirectional filters, poor date modeling, and high-cardinality text.

---

## Python / Data Engineering / NLP / ML (15)
1. **Pipeline stages?**  
   Ingestion -> Cleaning -> Features -> NLP -> ML -> Export -> BI.

2. **How did you handle missing values?**  
   Type-safe conversion + rule-based defaults for numeric fields.

3. **How did you remove duplicates?**  
   De-duplication on `post_id + platform + post_datetime`.

4. **Why feature engineering matters here?**  
   Derived metrics like engagement rate, CTR, posting hour, hashtag count improve signal.

5. **Why VADER for sentiment?**  
   It performs well on short, social-media style text and is lightweight.

6. **How did you define campaign success?**  
   Threshold-based label from engagement-rate benchmarks.

7. **Model types used?**  
   Regression for engagement prediction, classification for campaign success.

8. **Evaluation metrics used?**  
   Regression: MAE/RMSE/R2; Classification: Accuracy/F1.

9. **How did you avoid leakage?**  
   Split data before evaluation and kept targets separate from engineered predictors.

10. **Why pipeline objects in scikit-learn?**  
    Reproducible preprocessing + modeling in one consistent artifact.

11. **How were categorical variables handled?**  
    OneHotEncoder in a ColumnTransformer.

12. **How did you persist models?**  
    Exported with `joblib` to `/models`.

13. **How did you ensure reproducibility?**  
    Fixed random seeds, structured scripts, requirements file, and deterministic transformations.

14. **What would you improve next?**  
    Add time-aware validation and experiment tracking.

15. **How do predictions become business actions?**  
    Surface low-performing segments and recommended posting windows/content types.

---

## SQL / Analytics (10)
1. **Why separate dimensions and facts?**  
   Facts store events/metrics; dimensions provide slicing attributes.

2. **Primary key strategy used?**  
   Surrogate keys for dimensions; natural IDs where appropriate (campaign/influencer).

3. **How is idempotent loading achieved?**  
   `MERGE` for dimensions + `NOT EXISTS` checks for fact inserts.

4. **How is date modeled?**  
   `date_id` key (YYYYMMDD) + rich date attributes in `dim_date`.

5. **How do you ensure data quality in SQL load?**  
   Staging table, type constraints, duplicate-safe unique logic.

6. **Why indexing fact FKs?**  
   Faster joins and slicer response in BI.

7. **What is campaign ROI query logic?**  
   `(SUM(revenue)-SUM(spend))/SUM(spend)` grouped by campaign/date.

8. **How to scale this design?**  
   Partition fact by date and implement incremental loads.

9. **How do you validate star schema integrity?**  
   FK checks, unmatched-key audits, and uniqueness tests.

10. **What is one key analytics insight from this project?**  
    Engagement quality depends on both content format and posting time, not volume alone.

