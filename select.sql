-- no 1
SELECT c.name, c.city, o.book_title, o.price, o.order_date FROM orders AS o JOIN customers AS c ON customer_id = c.id WHERE c.city = 'Jakarta' OR c.city = 'Bandung' AND o.price >= 180000 ORDER BY o.price DESC;

-- no 2
SELECT c.city, SUM(o.price) AS total_spent FROM orders AS o JOIN customers AS c ON o.customer_id = c.id GROUP BY c.city HAVING SUM(o.price) > 3000000;

-- no 3
SELECT c.name, c.city, o.book_title, o.price, o.order_date FROM orders AS o JOIN customers AS c ON o.customer_id = c.id WHERE o.order_date BETWEEN '2024-02-01' AND '2024-03-31' AND o.book_title LIKE '%SQL%' ORDER BY o.order_date DESC;

-- no 4
SELECT c.name, c.city, COUNT(o.book_title) AS total_books, SUM(o.price) AS total_spent, CAST(AVG(o.price) AS REAL) AS avg_price FROM orders AS o JOIN customers AS c ON customer_id = c.id GROUP BY c.name, c.city HAVING COUNT(o.book_title) >= 4 ORDER BY SUM(o.price) DESC;    