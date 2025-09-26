# Elevate_Labs_Task_4
eCommerce SQL Data Analysis
📌 Project Overview
This project focuses on analyzing an eCommerce dataset using SQL.
The tasks include:

Writing basic and advanced SQL queries.
Using different types of SQL JOINs.
Creating subqueries and views.
Optimizing queries using indexes.
Performing data analysis to generate insights.
The project demonstrates SQL concepts using MySQL, but the queries are compatible with PostgreSQL and SQLite with minor changes.

📂 Dataset Information
The dataset used is: Online-eCommerce.csv

Columns:
Column Name	Description
Order_Number	Unique identifier for each order
State_Code	Code for the state where the order was placed
Customer_Name	Name of the customer
Order_Date	Date when the order was placed
Status	Status of the order (Delivered, Order, etc.)
Product	Product name
Category	Product category (e.g., SSD, CPU, RAM)
Brand	Product brand (e.g., Samsung, Intel)
Cost	Cost price per unit
Sales	Selling price per unit
Quantity	Number of units sold
Total_Cost	Total cost (Cost * Quantity)
Total_Sales	Total sales (Sales * Quantity)
Assigned Supervisor	Supervisor responsible for the order
📊 Key Insights

Based on the SQL analysis, here are some key findings from the dataset:

Top Performing Category

The SSD category generated the highest total revenue.

Suggests strong demand for high-performance storage products.

High Value Customers

A few customers contributed to a large percentage of overall revenue.

These customers can be targeted for loyalty programs and exclusive offers.

State-Wise Sales Performance

Andhra Pradesh (AP) and Maharashtra (MH) had the highest order volumes and revenue.

Indicates these are key markets for expansion and marketing efforts.

Supervisor Performance

Certain supervisors consistently handled more high-value orders.

Tracking supervisor-level performance helps identify best practices and training needs.

Revenue Trends

Peak sales occurred around specific dates, possibly during festive or promotional periods.

This insight helps in planning future sales campaigns.
Repository Contents--
Online-eCommerce.csv → Dataset.

SQL Output Screenshots.pdf → Screenshots of Output(for easy sharing).

SQL-connection → python code to import csv file to sql database(jupyter notebook).

Sql_Queries → SQL File containing all sql query.

README.md → Project documentation (this file).

🙋 Interview Prep Questions 1.What is the difference between WHERE and HAVING? 2.What are the different types of joins? 3.How do you calculate average revenue per user in SQL? 4.What are subqueries? 5.How do you optimize a SQL query? 6.What is a view in SQL? 7.How would you handle null values in SQL?
