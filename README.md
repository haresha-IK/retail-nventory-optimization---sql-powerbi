Retail Inventory Optimization – SQL & Power BI Project
 Project Overview

This project demonstrates an end-to-end Retail Inventory Optimization solution using:

SQL (MySQL)

CSV data import

Relational database modeling

Business KPI analysis

Power BI interactive dashboard

The goal is to analyze sales performance, identify slow-moving inventory, and detect stock risk products to improve operational efficiency.

 Business Problem

Retail businesses often face:

Overstocking of slow-moving products

Stockouts due to poor reorder planning

Lack of visibility into revenue and profit drivers

This project solves these issues using structured data modeling and business intelligence tools.

 Dataset Structure

The project uses three core tables:

1️⃣ Products Table

ProductID (Primary Key)

ProductName

Category

CostPrice

SellingPrice

2️⃣ Sales Table

SaleID (Primary Key)

ProductID (Foreign Key)

Store

SaleDate

QuantitySold

3️⃣ Inventory Table

InventoryID (Primary Key)

ProductID (Foreign Key)

Store

StockQuantity

ReorderLevel

 Data Model Relationships

The database follows a relational structure:

Products (1) → Sales (Many)

Products (1) → Inventory (Many)

Relationship Type: One-to-Many

This same relationship model is recreated inside Power BI.

 SQL Analysis Performed

Key business queries include:

Total Revenue by Product

Total Profit by Product

Revenue by Category

Store-wise Revenue

Stock Risk Detection (StockQuantity < ReorderLevel)

Inventory Turnover Ratio Calculation

 Power BI Dashboard Features

The interactive dashboard includes:

🔹 KPI Cards

Total Revenue

Total Profit

Stock Risk Products Count

Average Inventory Turnover

🔹 Visualizations

Revenue by Product (Clustered Bar Chart)

Revenue by Category (Donut Chart)

Profit by Product (Column Chart)

Inventory Turnover by Product (Bar Chart)

Stock Risk Table (Filtered Visual)


 Slicers

Store


 Key Insights

Certain products generate significantly higher revenue.

Some products show lower inventory turnover (slow-moving items).

Stock risk items are identified using reorder level comparison.

Revenue trends vary across stores.

 Tools Used

MySQL

Power BI

CSV Data Import

DAX (Data Analysis Expressions)

GitHub
