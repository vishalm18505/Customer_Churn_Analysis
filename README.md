# Telco Customer Churn Analysis

## Problem Statement
A telecom company is losing customers. This project finds which customers are leaving, what is linked to churn, and what the company can do to reduce it.

## Tools Used
- **Python** (Pandas, NumPy, Matplotlib, Seaborn): cleaning and exploratory analysis
- **MySQL**: business queries using CTEs, subqueries and window functions
- **Power BI** (DAX): two-page interactive dashboard

## Dataset
Telco Customer Churn dataset: 7,043 customers, 21 columns.

## Dashboard
[View the full dashboard (PDF)](churn%20analysis%20dashbord.pdf)

### Overview
![Overview](images/overview%20dashbord.png)

### Risk Analysis
![Risk Analysis](images/risk%20dashbord.png)

## Key Findings
| Area | Finding |
|---|---|
| Overall churn | 26.54% (1,869 of 7,043 customers) |
| Revenue impact | 139,131 in monthly charges lost (30.5%) |
| Contract | Month-to-month 42.71%, one year 11.27%, two year 2.83% |
| Payment method | Electronic check has the highest churn (45.29%) |
| Internet service | Fiber optic 41.89%; month-to-month fiber optic 54.61% |
| Support services | 48.96% without Tech Support and Online Security, 9.01% with both |
| Senior citizens | 41.68%, compared with 23.61% for others |
| High-risk active customers | 331 (month-to-month, electronic check, tenure up to 12 months) |

## Recommendations
1. Offer discounts to move month-to-month customers to longer contracts.
2. Bundle Tech Support and Online Security.
3. Encourage electronic check users to switch to auto-payment.
4. Give extra support to customers in their first 12 months.
5. Investigate why fiber optic customers are leaving.

## Project Files
| File | Description |
|---|---|
| `Customer_Churn_Analysis.ipynb` | Data cleaning and EDA |
| `churn_analysis.sql` | SQL queries |
| `churn.pbix` | Power BI dashboard |
| `churn.pdf` | Dashboard export |
| `data/` | Original dataset |
| `telco_churn_clean.csv` | Cleaned dataset |
| `images/` | Dashboard screenshots |

## How to Run
1. Run the notebook. It reads `data/WA_Fn-UseC_-Telco-Customer-Churn.csv` and creates `telco_churn_clean.csv`.
2. In MySQL, create a database named `churn_analysis`, import the cleaned CSV as `churn_data`, then run `churn_analysis.sql`.
3. Open `churn.pbix` in Power BI Desktop.

## Author
Vishal
