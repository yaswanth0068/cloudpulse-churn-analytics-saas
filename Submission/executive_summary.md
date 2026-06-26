# CloudPulse Churn Intelligence — Executive Summary

**Prepared by:** Yaswanth | **Date:** 2024 | **Dataset:** 7,043 customers

---

## The Problem
CloudPulse is losing 26.5% of its customer base annually. At current MRR,
this represents approximately $139,000 in monthly recurring revenue at risk —
revenue that could be retained with targeted intervention.

## What the Analysis Found

**Contract type is the single biggest churn lever.**
Month-to-month customers churn at 43% — 14× higher than two-year subscribers.
Converting even 10% of month-to-month customers to annual plans would
significantly reduce this exposure.

**New customers (0-1 year tenure) are the highest-risk segment.**
58.8% of MRR in this cohort is lost to churn. The first 12 months are the
critical retention window.

**Fiber optic customers churn at 3× the rate of DSL customers.**
This suggests a product-value mismatch — high-paying customers are not
receiving proportional value, particularly those without TechSupport or
OnlineSecurity add-ons.

**Feature adoption is a strong retention signal.**
Customers with TechSupport churn at roughly half the rate of those without it.
Cross-selling support features to at-risk segments is a low-cost retention lever.

## Model Performance
A Random Forest classifier trained on behavioral and plan data achieves
ROC-AUC 0.84, correctly identifying 75% of customers who will churn.

## Recommended Actions
1. Offer contract upgrade incentives to month-to-month Fiber optic customers
   in their first 6 months
2. Bundle TechSupport and OnlineSecurity into onboarding for new Fiber optic customers
3. Have the retention team contact the 1,000+ customers with churn
   probability ≥ 70% before end of month

---
*Full analysis: see Final Report and Power BI dashboard*