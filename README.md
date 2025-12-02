# BlinkIT SQL Data Analysis Project

This project analyzes the BlinkIT Grocery Sales Dataset using SQL to understand sales behavior, product performance, outlet trends, and customer preferences. The dataset includes details such as item identifiers, weights, fat content, visibility, pricing, outlet type, outlet size, and total item sales.

---

## Problem Statement

The objective of this project is to analyze the grocery sales data and answer key business questions such as:

- What are the highest and lowest priced items?
- How do item types differ in sales, weight, and visibility?
- How does outlet size, location, and establishment year impact sales?
- What are the sales differences between Low Fat and Regular products?
- Which product categories generate the highest total sales?

The dataset contains 12 columns including Item_Identifier, Item_Weight, Item_Fat_Content, Item_Type, Item_MRP, Outlet_Size, Outlet_Type, Outlet_Location_Type, and Item_Outlet_Sales.

---

## Procedure

### 1. Data Exploration
- Displayed all Item Identifiers.
- Retrieved unique values for Item_Fat_Content, Item_Type, Outlet_Size, Outlet_Type, and Outlet_Location_Type.
- Performed MAX, MIN, COUNT, and AVG calculations on numeric columns such as Item_Weight, Item_MRP, and Item_Outlet_Sales.

### 2. Descriptive Analysis
- Grouped data by Item_Type, Outlet_Type, Outlet_Size, Fat_Content, and Location_Type.
- Calculated:
  - Maximum and minimum values
  - Averages
  - Total sales
  - Category-level comparisons

### 3. Sales Insights
- Extracted sales trends based on Item_Type and Outlet_Type.
- Identified categories with highest and lowest total sales.
- Compared sales based on Outlet Size, Outlet Location (Tier 1/2/3), and Store Establishment Year.
- Analyzed the difference in sales between Low Fat and Regular products.

---

## Results & Key Insights

- Highest Item_MRP ≈ 266; Lowest Item_MRP ≈ 31.
- Average Item_Weight ≈ 12.86 kg.
- Majority of items fall under Low Fat category (5500+ items).
- Sales distribution varies across Outlet Types and Outlet Sizes.
- Item_Type categories such as Fruits & Vegetables and Snack Foods show strong sales performance.
- Tier 1 locations show distinct and higher-category sales trends.
- Low Fat category contributes significantly to total outlet sales.

Full SQL queries and outputs are included in the `blinkIT.sql` file.

---

## Skills Demonstrated

- SQL Querying  
- Aggregation & Grouping  
- Data Filtering & Sorting  
- Descriptive Statistics  
- Business Data Analysis  
- Insight Extraction  

---

## File Included

- `blinkIT.sql` – Contains all 51 SQL queries and results for the BlinkIT case study.
- `BlinkIT datasets.txt` - Contains data

