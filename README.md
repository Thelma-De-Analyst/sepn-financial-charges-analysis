# SEPN Charges Data Analysis & Relational Database Design

**Author:** Thelma Ezeh Ukamaka  
**Course:** SQL  
**Instructor:** Dr. Sam  
**Date:** March 21, 2026  

## 📌 Project Overview
This project focuses on the end-to-end design, bulk ingestion, transformation, and multi-year analysis of SEPN charges data across three distinct financial fiscal years: 2022/2023, 2023/2024, and 2024/2025. The core objective is to construct a normalized, multi-table database architecture using MySQL to isolate metrics on customer charges, residual band groupings, and demand classifications.

## 🛠️ Tech Stack & Tools Used
* **Database Management System:** MySQL Server 8.0+
* **Interface / GUI:** MySQL Workbench
* **SQL Techniques:** Multi-table Inner Joins, Table Truncation, Conditional Aggregations, Bulk `LOAD DATA INFILE` Operations, Mathematical Transformation Views.

## 🗄️ Relational Database Architecture
To handle changing schemas (such as the introduction of residual bands), the data was normalized across three distinct financial tables:
1. `sepn_charges_2022_23_tb`: Base year baseline data structured without residual band columns.
2. `sepn_charges_2023_24_tb`: Integrated structural updates containing residual charging metrics.
3. `sepn_charges_2024_25_tb`: Modernized schema incorporating updated dynamic bands.

## 🔄 Core Pipeline Implementation

### 1. Secure Bulk Data Ingestion
Utilized optimized pipeline loaders to clear out existing arrays and stream raw CSV files cleanly:
* Enforced security protocol tracking by isolating explicit localized file pathways using general security parameters.
* Managed layout formats using explicit `FIELDS TERMINATED BY ','` and `LINES TERMINATED BY '\n'` rule wrappers.

### 2. Strategic Business Analytics & Queries
* **Multi-Year Import Cost Comparisons:** Combined all three distinct fiscal years via overlapping custom table aliases joined on `cust_name` to observe changing financial obligations over time.
* **Demand Segmentation Modeling:** Isolated business market footprints by dividing audiences into Non-Final Demand Customers (`Residual_Charging_Band = 0`) and Final Demand active contributors (`BETWEEN 1 AND 4`).
* **Operational Cost Normalization:** Converted macro annualized fixed fees directly down into granular daily cost metrics (`Import_fixed_charge / 365`) wrapped inside reusable physical Database Views.

## 📈 Key Insights & Strategic Recommendations
* **Indexing Optimization:** Implement dedicated primary and secondary column indexes across joined tracking identifiers to speed up future multi-year analytics queries.
* **Automation:** Transition static manual batch operations into automatic scheduling scripts to dynamically pull and append ongoing quarterly entries.

