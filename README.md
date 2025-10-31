# 🛍️ E-commerce Funnel & Cohort Analysis (SQL)

### 🔍 Overview
This project analyses over **1 million e-commerce user journeys** to uncover funnel drop-offs, retention patterns, and high-value customer segments.  
Using **advanced SQL queries**, it builds conversion funnels and cohort retention models to drive insights for **marketing effectiveness** and **customer lifecycle optimisation**.

---

## 🎯 Objectives
- Build an **end-to-end conversion funnel** to track user progression from order placement to delivery  
- Identify **bottlenecks** and calculate funnel conversion rates  
- Conduct **cohort analysis** to measure user retention and repeat purchase behaviour  
- Provide actionable insights to **improve campaign ROI** and **reduce churn**

---

## 🧠 Dataset
Data sourced from the **Olist Brazilian E-commerce dataset**, including:
- `customers` – customer demographics  
- `orders` – order lifecycle timestamps & status  
- `order_items` – product & pricing details  
- `payments` – payment type and transaction data  
- `products` – product category & dimensions  

---

## 🛠️ Tech Stack
| Tool | Purpose |
|------|----------|
| **SQL (MySQL)** | Core analytics, joins, cohort modeling |
| **Excel / CSV exports** | Visualization & reporting (optional) |
| **ERD & Query Design** | Schema creation, joins, retention tracking |

---

## 📊 Key Analyses
1. **Conversion Funnel**
   - Tracked progression through funnel stages: Orders Placed → Shipped → Delivered → Cancelled  
   - Computed conversion, shipping, delivery, and cancellation rates  

2. **Cohort Retention**
   - Built user cohorts by first purchase month  
   - Measured month-over-month active retention rate  

3. **Customer Behavior Analysis**
   - Identified regions, product categories, and channels with the highest drop-off  
   - Highlighted top-retaining customer cohorts  

---

## Insights 
- **Exceptional Funnel Efficiency**: Out of 99,441 orders placed, 97,585 (98.13%) were shipped and 96,478 (97.02%) successfully delivered, showcasing an exceptionally smooth fulfilment pipeline.
- **Low Cancellation Rate**: Only 1.24% of total orders were cancelled or marked unavailable — far below typical industry benchmarks (3–5%) — indicating strong inventory control and accurate product listings.
- **Reliable Delivery Operations**: The minimal 1% gap between shipped and delivered orders suggests high logistical reliability and customer satisfaction across the order lifecycle.
- **Business Implication**: With operational efficiency already optimised, future improvements should focus on retention and re-engagement through cohort-based loyalty programs and personalised campaigns.

---

## 🚀 Impact
- Enabled identification of key **funnel bottlenecks** and **retention opportunities**  
- Provided a SQL-driven framework for **marketing performance evaluation**  
- Demonstrated ability to translate raw transactional data into **business growth insights**

