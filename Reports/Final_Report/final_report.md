# CloudPulse Churn Intelligence — Final Report

## 1. Introduction
- Business context and problem definition
- Project objectives and scope

## 2. Data Overview
- Dataset: IBM Telco Customer Churn (7,043 rows, 21 features)
- Reframed as CloudPulse SaaS data
- Key columns: tenure, Contract, MonthlyCharges, TotalCharges, Churn

## 3. Data Cleaning (Notebook 01)
- TotalCharges: 11 rows had whitespace nulls (new customers, tenure=0)
  → filled with MonthlyCharges value
- Binary columns converted from Yes/No to 1/0
- Engineered: tenure_band, revenue_tier

## 4. SQL Analysis (Notebook 02, SQL/)
- Q1: Churn by contract — Month-to-month at 43%
- Q2: Churn by tenure — 0-1 year cohort at 47%
- Q3: MRR at risk — $68K/month from new month-to-month customers alone
- Q4: Feature adoption — TechSupport halves churn rate
- Q5: LTV ranking via window functions
- Q6: Payment method — Electronic check has highest churn
- Q7: At-risk hit list — 25 high-value targets identified

## 5. Exploratory Data Analysis (Notebook 03)
- Chart 1: Churn rate by contract type
- Chart 2: Churn drops steadily with tenure
- Chart 3: Feature adoption vs churn (all 5 features reduce churn)
- Chart 4: Churned customers pay more on average
- Chart 5: Fiber optic churn 3× DSL
- Chart 6: Contract × Tenure heatmap — worst cell is month-to-month + 0-1 year

## 6. Predictive Model (Notebook 04)
- Algorithm: Random Forest (200 trees, balanced class weights)
- Train/test split: 80/20, stratified
- Results: ROC-AUC 0.84, Recall 75% on churners
- Top features: tenure, MonthlyCharges, Contract, TotalCharges, InternetService

## 7. Power BI Dashboard
- Page 1: Executive overview — KPIs, churn by segment, internet service split
- Page 2: Retention hit list — at-risk table, scatter, slicers

## 8. Excel Summary
- Sheet 1: KPI summary for stakeholders
- Sheet 2: Churn by contract and tenure
- Sheet 3: At-risk customers (prob ≥ 0.70), high-risk rows highlighted

## 9. Recommendations
[paste from executive summary section 3]

## 10. Limitations
- Dataset is synthetic (IBM sample) — patterns may not reflect a real company
- Model trained without time-series features (no usage logs, support tickets)
- Class imbalance handled via balanced weights, not SMOTE

## 11. Future Scope
- Add cohort analysis (monthly retention curves)
- Build a Streamlit app for the churn score lookup
- Retrain model monthly as new customer data arrives