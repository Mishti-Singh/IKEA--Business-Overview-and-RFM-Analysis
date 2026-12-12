# IKEA--Business-Overview-and-RFM-Analysis
Analyzed retail customer behavior using Python, SQL Server, and Power BI. Applied RFM analysis to segment customers into six groups, identify potential churn using a 90-day inactivity threshold, and build an interactive dashboard for customer retention insights and data-driven marketing decisions.
# Retail Customer Segmentation Using RFM Analysis

An end-to-end retail analytics project that uses **SQL, Python, and Power BI** to prepare transaction data, segment customers using Recency, Frequency, and Monetary (RFM) analysis, and present customer and revenue insights in a dashboard.



## Project Overview

Retail businesses need to understand which customers purchase recently, which return frequently, and which generate the most revenue. This project applies RFM analysis to transaction-level retail data and turns the results into a dashboard that can support customer engagement and retention decisions.

### Business Questions

- How recently has each customer purchased?
- How frequently does each customer place an order?
- How much recorded revenue is associated with each customer?
- Which customers fall into useful RFM-based segments?
- Which customers have been inactive for more than 90 days under the project's chosen rule?
- How do revenue and customer segments vary over time and across available countries or products?

## Tools and Technologies

- **SQL Server / SSMS** ΓÇö querying, data preparation, and validation.
- **Python** ΓÇö pandas-based data processing, RFM calculation, scoring, and segmentation.
- **Power BI** ΓÇö interactive reporting and visualization.
- **Excel** ΓÇö intermediate/export format where applicable.

## Methodology

### 1. Data Preparation

The transaction dataset contains fields such as `Invoice`, `Stockcode`, `Description`, `Quantity`, `InvoiceDate`, `Price`, `Customer_ID`, and `Country` (exact names may vary by source file). Data preparation may include correcting data types, parsing dates, checking missing values, and identifying duplicate records. Refer to the SQL script for the steps actually implemented.

### 2. RFM Metrics

RFM is calculated at the customer level:

| Metric | Meaning | Project interpretation |
|---|---|---|
| **Recency (R)** | Time since the customer's latest purchase | Lower recency means a more recent purchase. |
| **Frequency (F)** | Number of distinct invoices/orders | Higher frequency indicates more repeat purchasing. |
| **Monetary (M)** | Sum of `Quantity ├ù Price` | Represents recorded transaction value, assuming `Price` is the unit price. |

The reference date used in the Python analysis is **10 December 2011**. Recency results will change if this reference date is changed.

### 3. RFM Scoring and Segmentation

Customers receive R, F, and M scores, and the project applies rule-based logic to group customers into the following segments:

| Segment | General interpretation |
|---|---|
| **Champions** | Recent, frequent, high-value customers. |
| **Loyal** | Customers with reasonably recent and frequent purchases. |
| **At Risk** | Previously frequent customers who have not purchased recently. |
| **New** | Recently active customers with low purchase frequency. |
| **Needs Attention** | Customers who may benefit from targeted engagement. |
| **Lost** | Customers who do not match the preceding segment rules. |

These labels depend on the thresholds and conditions in the Python code; they are not universal definitions.

### 4. Inactivity / Churn Proxy

The analysis flags customers with `Recency > 90` days in a Boolean column named `IsChurned`.

This is an **inactivity-based proxy**, not proof of permanent churn and not a trained or validated churn-prediction model.

### 5. Export and Dashboard

Customer-level RFM metrics are merged with transaction-level data using `Customer_ID`. The prepared dataset can include `InvoiceMonth`, `Revenue` (`Quantity ├ù Price`), RFM metrics and scores, customer segment, and the inactivity flag. The Python workflow exports the prepared data to `EcommerceDashboardData.xlsx` for use in Power BI.

The Power BI dashboard is intended to make customer, segment, revenue, and inactivity patterns easier to explore. Add screenshots of your actual report to `reports/figures/` and describe the visuals that are present in your dashboard.

## Repository Structure

Keep your repository organized like this, adjusting file names to match your actual files:

```text
retail-rfm-customer-segmentation/
Γö£ΓöÇΓöÇ README.md
Γö£ΓöÇΓöÇ requirements.txt
Γö£ΓöÇΓöÇ .gitignore
Γö£ΓöÇΓöÇ python/
Γöé   ΓööΓöÇΓöÇ retail_rfm_analysis.py       # or your actual .ipynb/.py filename
Γö£ΓöÇΓöÇ sql/
Γöé   ΓööΓöÇΓöÇ retail_rfm_analysis.sql      # your SQL Server queries
Γö£ΓöÇΓöÇ powerbi/
Γöé   ΓööΓöÇΓöÇ Retail_Customer_Dashboard.pbix
ΓööΓöÇΓöÇ reports/
    ΓööΓöÇΓöÇ figures/
        Γö£ΓöÇΓöÇ dashboard_overview.png
        ΓööΓöÇΓöÇ rfm_analysis.png
```

Only include screenshots if they exist. If your Python file, SQL script, or Power BI file has a different name, use that name in this structure.

## How to Run

### Python

1. Install Python and, if needed, Jupyter Notebook/JupyterLab.
2. Install the dependencies listed in `requirements.txt`:

   ```bash
   pip install -r requirements.txt
   ```

3. Obtain the source dataset from the original provider and place it in the location expected by your Python code.
4. Open your Python script or notebook and update input/output file paths if necessary.
5. Run the code in order and check that the expected output file, such as `EcommerceDashboardData.xlsx`, is generated.

### SQL Server

1. Open SQL Server Management Studio (SSMS) and connect to your SQL Server instance.
2. Open the SQL script in the `sql/` folder.
3. Check that database names, table names, and source-file import steps match your setup.
4. Execute the queries in the intended order and review the results and validation checks.

### Power BI

1. Open the `.pbix` file in Power BI Desktop.
2. If prompted, update the data-source path to the generated `EcommerceDashboardData.xlsx` file or the source configured in your report.
3. Refresh the data and verify the key measures and visuals.

**Important:** These steps assume the Python export is the data source used by Power BI. If your actual workflow connects Power BI directly to SQL Server, update this section to reflect that instead.

## Results

Add real results from your executed analysis here. Useful metrics include:

- Number of unique customers analyzed.
- Customer count and share in each segment.
- Total recorded revenue for the period.
- Number and percentage of customers with `Recency > 90` days.
- Differences in purchase frequency and monetary value across segments.

Do not add figures until you have verified them in your notebook, SQL results, or Power BI dashboard.

## Limitations

- Results depend on the completeness and quality of the source data.
- The reference date affects recency values and scores.
- Quantile-based scoring depends on the distribution of customer values and may require handling duplicate bin edges or ties.
- Segment labels depend on the rule-based thresholds implemented in the code.
- A 90-day inactivity threshold does not prove that a customer has permanently churned.
- Monetary value assumes `Price` is unit price and may not account for returns, discounts, shipping, taxes, or other adjustments unless those are handled in the analysis.

## Future Improvements

- Add data-quality checks and reproducible preprocessing functions.
- Compare customer segments over time using consistent observation windows.
- Validate a churn definition against a clearly defined business outcome.
- Add more segment-level trends and drill-through views in Power BI.
- Document business recommendations based on the actual results.

## Author

**Mishti Singh**  
Aspiring Data Analyst | SQL | Python | Power BI

- GitHub: (https://github.com/Mishti-Singh)
- LinkedIn: (www.linkedin.com/in/mishti-singh)

## Acknowledgements

Build under mentorship of Mansi Goel.

