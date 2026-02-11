#  E-Commerce Sales & Customer Segmentation Analysis

##  Project Overview

This project analyzes transactional e-commerce data to uncover business insights related to:

- Overall sales performance  
- Product and country-level revenue drivers  
- Customer segmentation using RFM (Recency, Frequency, Monetary) analysis  

The objective was to simulate a real-world analytics workflow using SQL and Power BI.

---

##  Tools & Technologies

- **MySQL** – Data exploration, business analysis, and RFM segmentation  
- **Power BI** – Interactive dashboard creation and storytelling  
- **CSV Dataset** – Raw transactional data  

---

##  Project Structure
```
ecommerce-analytics-project
│
├── data/
│ └── OnlineRetail.csv
│
├── sql/
│ ├── 01_schema.sql
│ ├── 02_exploratory_analysis.sql
│ ├── 03_business_analysis.sql
│ └── 04_rfm_analysis.sql
│
├── powerbi/
│ └── ecommerce_analytics_dashboard.pbix
│
├── screenshots/
│ ├── page1_sales_overview.png
│ ├── page2_products_geography.png
│ └── page3_customer_rfm.png
│
└── README.md
```


---

#  Dashboard Pages

##  Sales Overview

- Total Revenue  
- Total Orders  
- Monthly Revenue Trend  
- Customer Count  

![Sales Overview](screenshots/page1_sales_overview.png)

---

##  Products & Geography Insights

- Top Products by Revenue  
- Top Products by Units Sold  
- Revenue by Country  
- Interactive tooltip analysis  

![Products & Geography](screenshots/page2_products_geography.png)

---

##  Customer Insights (RFM Analysis)

- RFM Segmentation  
- Revenue by Customer Category  
- Champions, Loyal, At Risk, and Lost customers  

![Customer Insights](screenshots/page3_customer_rfm.png)

---

#  Key Business Insights

- Revenue is highly concentrated in the UK market.  
- High-volume products are not always the highest revenue drivers.  
- “Champions” customers generate a significant portion of total revenue.  
- RFM segmentation enables targeted retention and marketing strategies.  



