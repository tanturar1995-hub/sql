/* ASSIGNMENT 1 */	
	
/* SECTION 2 */	
	
/* 1. Write a query that returns everything in the customer table. */	
SELECT *	
FROM customer;	
	
/* 2. Write a query that displays all of the columns and 10 rows from the customer table, sorted by customer_last_name, then customer_first_ name.	
  */	
	
SELECT *	
FROM customer	
ORDER BY customer_last_name, customer_first_name	
LIMIT 10;	
	
/* 1. Write a query that returns all customer purchases of product IDs 4 and 9. */	
SELECT *	
FROM customer_purchases	
WHERE product_id IN (4, 9);

/*2. Write a query that returns all customer purchases and a new calculated column 'price' (quantity * cost_to_customer_per_qty)	
filtered by customer IDs between 8 and 10 (inclusive) using either:	
1.  two conditions using AND	
2.  one condition using BETWEEN	
*/	
-- option 2	
SELECT *, (quantity * cost_to_customer_per_qty) AS price	
FROM customer_purchases	
WHERE customer_id BETWEEN 8 AND 10;	
	
	
	
--CASE	
/* 1. Products can be sold by the individual unit or by bulk measures like lbs. or oz.	
Using the product table	
columns and add a column called prod_qty_type_condensed that displays the word “unit” */	
SELECT product_id, product_name,	
CASE WHEN product_qty_type = 'unit' THEN 'unit' ELSE 'bulk' END AS prod_qty_type_condensed	
FROM product;	
/* We want to flag all of the different types of pepper products that are sold at the market. Add a column to the previous query called pepper_flag that outputs a 1 if the product_name contains the word “pepper” (regardless of capitalization), and otherwise outputs 0 */	
	
	
SELECT product_id, product_name,	
CASE WHEN product_qty_type='unit' THEN 'unit' ELSE 'bulk' END AS prod_qty_type_condensed,	
CASE WHEN LOWER(product_name) LIKE '%pepper%' THEN 1 ELSE 0 END AS pepper_flag	
FROM product;	
	
--JOIN	
/* 1. Write a query that INNER JOINs the vendor table to the vendor_booth_assignments table on the	
vendor_id field they both have in common */	
SELECT *	
FROM vendor	
INNER JOIN vendor_booth_assignments ON vendor.vendor_id = vendor_booth_assignments.vendor_id	
ORDER BY vendor_name, market_date;	
-- AGGREGATE	
/* 1. Write a query that determines how many times each vendor has rented a booth	
at the farmer’s market by counting the vendor booth assignments per vendor_id. */	
SELECT vendor_id, COUNT(*) AS booth_rentals	
FROM vendor_booth_assignments	
GROUP BY vendor_id;	
/* 2. The Farmer’s Market Customer Appreciation Committee wants to give a bumper	
sticker to everyone who has ever spent more than $2000 at the market. Write a query that generates a list	
of customers for them to give stickers to	sorted by last name */

SELECT c.customer_id, c.customer_first_name, c.customer_last_name, SUM(cp.quantity * cp.cost_to_customer_per_qty) AS total_spent	
FROM customer c INNER JOIN customer_purchases cp ON c.customer_id = cp.customer_id	
GROUP BY c.customer_id	
HAVING total_spent > 2000	
ORDER BY c.customer_last_name, c.customer_first_name;

 /* 1. Insert the original vendor table into a temp.new_vendor and then add a 10th vendor:	
Thomass Superfood Store	a Fresh Focused store */
DROP TABLE IF EXISTS new_vendor;

CREATE TEMP TABLE new_vendor AS	
SELECT *
FROM vendor;	
INSERT INTO new_vendor	
VALUES (10, 'Thomass Superfood Store', 'Fresh Focused', 'Thomas', 'Rosenthal');

/* 1. Get the customer_id	month */

SELECT	
    customer_id,	
    STRFTIME('%m', market_date) AS month,	
    STRFTIME('%Y', market_date) AS year	
FROM customer_purchases;

/* 2. Using the previous query as a base	determine how much money each customer spent in April 2022. */

SELECT customer_id, SUM(quantity * cost_to_customer_per_qty) AS total_spent	
FROM customer_purchases
	
WHERE STRFTIME('%m', market_date)='04' AND STRFTIME('%Y', market_date)='2022'
GROUP BY customer_id;

	
