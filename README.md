# Restaurant Operations Analysis 🍽️

## 📖 Project Overview
**Taste of the World Café** debuted a new menu at the start of the year. As the newly hired Data Analyst, the assignment was to dig into the customer data to evaluate the performance of the new menu items. The goal was to determine which items are doing well, which are not, and discover what the top-spending customers seem to like best.

## 🎯 Objectives
The project is broken down into three main objectives:
1. **Explore the `menu_items` table** to get an idea of what's on the new menu.
2. **Explore the `order_details` table** to get an idea of the data that's been collected.
3. **Use both tables** to understand how customers are reacting to the new menu.

## 🗄️ Dataset / Schema
The analysis is based on a relational database consisting of two main tables:
- **`menu_items`**: Contains details about the dishes offered.
  - `menu_item_id` (Primary Key)
  - `item_name`
  - `category`
  - `price`
- **`order_details`**: Contains transaction-level data of customer orders.
  - `order_details_id` (Primary Key)
  - `order_id`
  - `order_date`
  - `order_time`
  - `item_id` (Foreign Key referenced to `menu_items`)

## 🛠️ Tech Stack
- **SQL**: Used for data creation, extraction, manipulation, aggregation, and analysis.

## 🔍 Key Analyses Performed
- **Menu Exploration**: Identified the total number of menu items, category breakdowns, and the least/most expensive items overall and within specific categories (e.g., Italian).
- **Order Analysis**: Analyzed the date range of orders, total number of distinct orders, and identified the orders with the highest number of items.
- **Customer Preferences**: Joined both tables to find the most and least popular menu items and overall category performance.
- **Top Customer Insights**: Identified the top 5 highest-spending orders and analyzed the specific categories they purchased from to understand premium customer preferences.

## 🚀 How to Run the Project
1. Open your preferred SQL environment (e.g., MySQL Workbench, PostgreSQL, etc.).
2. Execute the `01_database_setup.sql` script to automatically create the `restaurant_db` schema, set up the tables, and populate the dataset.
3. Execute the `02_data_analysis.sql` script to run the analytical queries and reproduce the insights.