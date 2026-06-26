# CloudPulse Churn Intelligence — End-to-End SaaS Analytics Project

## Overview
CloudPulse is a fictional SaaS company losing revenue to customer churn.
This project builds a complete analytics system — from raw data to executive 
dashboard — that identifies churn drivers, scores customers by risk, and 
surfaces actionable retention insights.

**ROC-AUC: 0.84 | Churn Rate: 26.5% | MRR at Risk: $139K**

---

## Business Questions Answered
1. What is the churn rate by contract type, tenure, and internet service?
2. Which product features correlate with customer retention?
3. How much Monthly Recurring Revenue (MRR) is at risk by segment?
4. Which customers should the retention team prioritize right now?
5. Can we predict individual churn probability for each customer?

---

## Tools & Technologies
| Layer | Tool |
|-------|------|
| Data Cleaning & EDA | Python (pandas, matplotlib, seaborn) |
| Predictive Modeling | scikit-learn (Random Forest) |
| SQL Analysis | SQLite via Python |
| Dashboard | Microsoft Power BI |
| Stakeholder Report | Microsoft Excel |

---

## Project Structure
Project_1/
├── Dataset/          # Raw and cleaned CSV files
├── Jupyter_Notebooks/# Cleaning, EDA, modeling notebooks
├── SQL/              # 7 analysis queries + DAX measures
├── PowerBI/          # .pbix dashboard file
├── Models/           # Saved Random Forest model (.pkl)
├── Outputs/          # CSVs, Excel summary, predictions
├── Images/           # EDA charts, model visuals, dashboard screenshots
└── Reports/          # Executive summary and final report

---

## Key Findings
- **Month-to-month customers churn at 43%** vs 11% (one-year) and 3% (two-year)
- **58.8% of MRR** in the 0-1 year / month-to-month segment is lost to churn
- Customers **without TechSupport churn at 2× the rate** of those with it
- **Fiber optic customers churn at 3× the rate** of DSL customers
- Random Forest model achieves **ROC-AUC of 0.84**, catching 75% of churners

---

## How to Run
```bash
git clone https://github.com/yaswanth0068/cloudpulse-churn-analytics-saas
cd cloudpulse-churn-analytics
pip install -r requirements.txt
jupyter notebook
```
Run notebooks in order: 00 → 01 → 02 → 03 → 04 → 05

---

## Dataset
IBM Telco Customer Churn — [Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)
Reframed as CloudPulse SaaS customer data for portfolio storytelling purposes.

---

## Author
Yaswanth | B.Tech CSE | Aspiring Data Analyst
[LinkedIn](https://www.linkedin.com/in/yaswanthgunda0068/) • [GitHub](https://github.com/yaswanth0068)
