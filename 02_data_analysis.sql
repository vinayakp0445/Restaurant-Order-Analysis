

--
-- query to find the number of items on the menu
--


SELECT COUNT(*) AS total_no_items
FROM menu_items;


--
-- least and most expensive items on the menu
--

SELECT item_name, category, price
FROM menu_items
ORDER BY price;

SELECT item_name, category, price
FROM menu_items
ORDER BY price DESC;


--
-- total no. of Italian dishes on the menu
--

SELECT COUNT(*) as no_italian_items
FROM menu_items
WHERE category = 'Italian';

--
-- least & most expensive Italian dishes
--

SELECT item_name, category, price
FROM menu_items
WHERE category = 'Italian'
ORDER BY price
LIMIT 1;

SELECT item_name, category, price
FROM menu_items
WHERE category = 'Italian'
ORDER BY price DESC
LIMIT 1;


--
-- no. dishes in each category and average dish price within each category
--

SELECT category,
	   COUNT(*) AS total_dishes,
       AVG(price) AS avg_price
FROM menu_items
GROUP BY category;


--
-- View the order_details table.
--

SELECT * FROM order_details;

--
-- date range
--

SELECT MIN(order_date), MAX(order_date)
FROM order_details;

--
-- total orders
--

SELECT COUNT(DISTINCT order_id)
FROM order_details;

--
-- total items ordered
--

SELECT COUNT(*)
FROM order_details;

--
-- Which orders had the most number of items
--

SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
ORDER BY num_items DESC;

--
-- Oders had more than 12 items
--

SELECT COUNT(*) FROM
(SELECT order_id, COUNT(item_id) AS num_items
FROM order_details
GROUP BY order_id
HAVING num_items > 12) AS num_orders;


--
-- Combine the menu_items and order_details tables into a single table
--

SELECT *
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id;


--
--  least and most ordered items , what categories were they in
--

SELECT item_name, category, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY item_name, category
ORDER BY num_purchases;

SELECT item_name, category, COUNT(order_details_id) AS num_purchases
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY item_name, category
ORDER BY num_purchases DESC;

--
--  top 5 orders that spent the most money
--

SELECT order_id, SUM(price) AS total_spend
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
GROUP BY order_id
ORDER BY total_spend DESC
LIMIT 5;

--
-- highest spend order. Which specific items were purchased
--

SELECT category, COUNT(item_id) AS num_items
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id = 440
GROUP BY category;

--
-- top 5 highest spend orders
--

SELECT order_id, category, COUNT(item_id) AS num_items
FROM order_details od
LEFT JOIN menu_items mi
ON od.item_id = mi.menu_item_id
WHERE order_id IN (440, 2075, 1957, 330,2675)
GROUP BY order_id, category;