# 🛒 Instacart Market Basket Analysis

## 📌 Project Description
This project analyzes customer purchase behavior using the **Instacart Market Basket dataset**. The goal is to identify patterns in how customers purchase products together and to extract meaningful insights that can support **product recommendations, cross-selling strategies, and business decision-making**.

The project starts by importing multiple transactional datasets that include order details, product information, and purchase history. These datasets are merged and cleaned to form a unified dataset suitable for analysis. The data is then transformed into a **transactional format**, which allows the application of **Market Basket Analysis (MBA)** techniques.

Using **Apriori** and **Eclat algorithms**, frequent itemsets and association rules are generated based on predefined support and confidence thresholds. The rules are evaluated using the **lift** metric to identify strong and valuable relationships between products. In addition, the project explores customer ordering behavior over time by visualizing order distribution across **hours of the day** and **days of the week**.

The final outputs include association rules and visualizations that provide actionable insights for improving product placement, promotional strategies, and recommendation systems.

---

## 🧰 Technologies / Tools / Libraries Used
- **R**
- **RStudio**
- **tidyverse**
- **dplyr**
- **arules**
- **arulesViz**
- **ggplot2**

---

## 📊 Output
- **Association Rules File:**
`instacart_asr.csv` containing rules sorted by lift

- **Visualizations:**
 
 ![Orders by Hour of Day](plots/Order_by_hour.png)

  ![Orders by Day of Week](plots/Order_by_day.png)
  
- Graph visualization of association rules

---

## 📈 Key Insights
- Orders peak during **daytime hours**, indicating the most active shopping period.
- **Weekends** show higher order volumes compared to weekdays.
- Products with high **lift values** indicate strong purchase relationships.
- Identified associations can be used for **product bundling and recommendation systems**.

---

## ▶️ How to Run the Project
```bash
### Open RStudio
### Set the working directory
setwd("path/to/Instacart-Market-Basket-Analysis")

### Run the analysis script
source("instacart_analysis.R")

---
> **Data Source:** Kaggle

>Note : The dataset can be  doenloaded from kaggle and place in the project root to reproduce the analysis
