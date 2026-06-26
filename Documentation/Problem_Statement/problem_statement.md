# Problem Statement — CloudPulse Churn Intelligence Project

## Business Context
CloudPulse is a fictional B2C SaaS company offering internet and tech support 
subscription plans. Like most SaaS businesses, it faces ongoing customer churn 
that directly impacts Monthly Recurring Revenue (MRR) and growth targets.

## Business Problem
The retention team has no systematic way to identify at-risk customers before 
they cancel. Decisions are reactive, not proactive.

## Project Goal
Build an end-to-end analytics system that:
- Quantifies churn across customer segments
- Identifies behavioral and demographic churn drivers
- Predicts which customers are at highest risk
- Delivers actionable insights through a Power BI dashboard

## Business Questions
1. What is the overall churn rate by plan type, contract length, and tenure band?
2. Which product features (e.g., TechSupport, StreamingTV) correlate most with retention?
3. What does MRR look like across segments, and where is revenue most at risk?
4. Which customers should the retention team contact this week?
5. Can we predict churn probability for each customer?

## Dataset
- Source: IBM Telco Customer Churn (via Kaggle)
- Reframed as: CloudPulse SaaS customer data
- Rows: 7,043 customers | Columns: 21 features
- Churn label: Binary (Yes/No)

## Success Criteria
- SQL queries answering all 5 business questions above
- Power BI dashboard usable by a non-technical manager
- Churn model with >78% accuracy and interpretable feature importance
- Executive summary readable in under 2 minutes