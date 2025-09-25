/*Display all the data of customers*/
SELECT * FROM customers;

/*Display the product_name and category for products which their price is between 5000 and 10000*/
SELECT product_name, category FROM products where price BETWEEN 5000 AND 10000;

/*Display all the data of products sorted in descending order of price.*/
SELECT * FROM product ORDER BY price DESC;

/*isplay the total number of orders, the average amount, the highest total amount and the lower total amountFor each product_id, display the number of orders*/
SELECT SUM(quantity), product_id, AVG(total_amount), 
MAX(total_amount), MIN(total_amount), COUNT(*)
FROM orders GROUP BY product_id;

/*Display the customer_id which has more than 2 orders   */
SELECT customer_id FROM orders GROUP BY customer_id HAVING count(*) > 2;

/*For each month of the 2020 year, display the number of orders*/
SELECT count(*), EXTRACT(MONTH FROM orderdate) AS Month FROM orders 
where EXTRACT(YEAR FROM orderdate) = '2020'
GROUP BY Month;

/*For each order, display the product_name, the customer_name and the date of the order*/
SELECT p.product_name, c.customer_name, o.orderdate
FROM orders o 
INNER JOIN product p ON o.product_id = p.product_id
INNER JOIN customer c ON o.customer_id = c.customer_id

/*Display all the orders made three months ago */
SELECT * FROM orders 
where orderdate >= DATEADD(MONTH, -3, CAST(GETDATE() AS DATE))
  AND orderdate < DATEADD(MONTH, -2, CAST(GETDATE() AS DATE));

/*Display customers (customer_id) who have never ordered a product*/
SELECT customer_id
FROM customer
WHERE customer_id NOT IN (SELECT customer_id FROM orders);