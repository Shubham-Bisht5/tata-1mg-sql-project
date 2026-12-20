# tata-1mg-sql-project
SQL-based data analysis project on a simulated Tata 1mg dataset using MySQL. Explores sales performance, order trends, customer distribution, express delivery efficiency, and year-over-year sales growth using SQL queries, joins, CTEs, and aggregations.

# Tata 1mg – SQL Data Analytics Project

## 📌 Overview

This project focuses on analyzing a simulated Tata 1mg dataset using **MySQL** to explore business performance, sales trends, customer distribution, and delivery efficiency.

The objective is to extract meaningful insights from raw data using SQL queries and present the findings through a PowerPoint presentation created with **Gamma AI**.

## 📂 Dataset

The project uses a simulated dataset designed for learning and analysis purposes. It is not affiliated with Tata 1mg.

- **Data Period:** January 2025 – October 2026
- **Database:** `tata1mg_db`
- **Database Version:** MySQL 8.0+
- **Data Model:** Relational database

The dataset contains tables covering:

- Cities
- Customers
- Products
- Orders
- Order Items
- Lab Tests
- Lab Bookings
- Phlebotomists
- Consultations

## 🛠️ Tools & Technologies

- **MySQL:** Database management and SQL querying
- **MySQL Workbench:** Executing SQL queries and exploring data
- **Gamma AI:** Creating a PowerPoint presentation to communicate key findings
- **SQL:** Data exploration, analysis, and insight generation

## 🔍 Project Steps

1. **Database Setup:** Imported the dataset and created the relational database in MySQL.

2. **Data Exploration:** Explored database tables, columns, relationships, and available records.

3. **SQL Analysis:** Wrote SQL queries to analyze business performance and identify trends.

4. **Business Analysis:** Examined key metrics, including:
   - Total orders and delivered orders
   - Revenue and Average Order Value (AOV)
   - Top 10 cities based on order volume
   - Percentage contribution of top cities to total orders
   - Express delivery orders taking more than 60 minutes
   - Year-over-Year (YoY) sales growth for the Fever & Cold category

5. **Presentation:** Used Gamma AI to create a PowerPoint presentation summarizing the analysis and key findings.

## 📊 Key Areas of Analysis

- **Sales Performance:** Evaluated order volume, delivered orders, revenue, and AOV.
- **Geographical Analysis:** Identified cities contributing the highest number of orders.
- **Delivery Performance:** Analyzed express delivery delays across different cities.
- **Category Performance:** Compared Fever & Cold category sales between September–October 2025 and September–October 2026.

## 📈 Results & Deliverables

The project demonstrates how SQL can be used to transform structured business data into meaningful insights.

Key deliverables include:

- SQL scripts containing business-focused analytical queries.
- Analysis of sales, order trends, and delivery performance.
- City-wise and category-wise performance comparisons.
- A PowerPoint presentation created using Gamma AI to communicate the analysis.

## ▶️ How to Run

1. Install **MySQL 8.0 or later** and open MySQL Workbench.
2. Clone or download this repository.
3. Open the database setup SQL file (`tata1mg_db.sql`).
4. Execute the script to create the database and populate the tables.
5. Open the analysis SQL file (`tata1mg_db project.sql`).
6. Execute the queries to explore the business metrics and generate insights.
7. Review the PowerPoint presentation for a summary of the analysis.

**Note:** The database setup script contains `DROP DATABASE IF EXISTS`. Review this command before execution, as it can delete an existing database with the same name.

## ⚠️ Dataset Disclaimer

This project uses simulated data for educational and portfolio purposes only. It is not official Tata 1mg data and is not affiliated with or endorsed by Tata 1mg.

---

**Project Type:** Data Analytics | SQL | Business Analysis
