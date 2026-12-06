# Semiconductor Manufacturing & Quality Analysis

## Project Overview
This project analyzes synthetic semiconductor manufacturing data to understand production performance, identify defect patterns, and monitor product quality.

The analysis focuses on identifying tools and production shifts with higher defect rates and tracking daily quality trends.

## Dataset
- **Source:** [StratumStats – Process Measurements Dataset](https://stratumstats.com/datasets/process-measurements/)
- **Records:** 2,000
- **Columns:** 13
- **Data type:** Synthetic semiconductor manufacturing data

*Note: This is a synthetic dataset created for learning and portfolio purposes. It does not represent actual company production data.*

## Tools & Technologies
- **MySQL:** Data querying, aggregation, joins, subqueries, CTEs, and window functions.
- **Python:** Pandas, Matplotlib, and data analysis.
- **Power BI:** Data visualization and dashboard development.

## Key Analysis
- Analyzed total units inspected and production failures.
- Calculated overall and tool-wise defect percentages.
- Compared defect rates across production shifts.
- Examined production disposition (Pass, Rework, Scrap).
- Tracked daily defect percentage trends.

## Key Findings
- Total units inspected: approximately 147K.
- Total failures: 3,244.
- Overall defect percentage: approximately 2.21%.
- Tool-B recorded the highest defect percentage.
- Swing shift showed the highest shift-wise defect percentage.

## Business Recommendations
1. Investigate Tool-B to identify possible causes of higher defect rates.
2. Review Swing shift processes and operating conditions.
3. Monitor daily defect trends to identify unusual increases.
4. Track Pass, Rework, and Scrap distribution regularly.
5. Implement preventive maintenance and regular quality checks.

## Power BI Dashboard
[View the Semiconductor Manufacturing & Quality Analysis Dashboard](https://drive.google.com/file/d/10ZeH4fj0Mkbh2xH6bm3hr_Dzf-t9AF7Z/view?usp=drive_link)

*Make sure the Google Drive file sharing setting is set to “Anyone with the link – Viewer” so recruiters can open the dashboard.*

## Project Files
- `process_measurements.csv` – Dataset
- `Semiconductor_Manufacturing_Quality_Analysis.ipynb` – Python analysis notebook
- `Semiconductor_Manufacturing_Quality_Analysis.sql` – SQL queries
- `Semiconductor_Manufacturing_Quality_Analysis.pbix` – Power BI dashboard file

## Conclusion
This project demonstrates how SQL, Python, and Power BI can be used together to analyze manufacturing data, identify quality issues, and generate actionable business recommendations.
