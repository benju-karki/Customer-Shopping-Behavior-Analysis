
---- Q1. What are the 10 most expensive purchases?
SELECT customer_id, item_purchased, category, location, purchase_amount
FROM customer
ORDER BY purchase_amount DESC
LIMIT 10;

-- Q2. What is the total revenue, average purchase, and number of purchases overall?
SELECT SUM(purchase_amount) AS total_revenue,
       ROUND(AVG(purchase_amount), 2) AS avg_purchase,
       COUNT(*) AS total_purchases
FROM customer;

-- Q3. How much revenue does each category generate?
SELECT category,
       COUNT(*) AS purchases,
       SUM(purchase_amount) AS revenue
FROM customer
GROUP BY category
ORDER BY revenue DESC;

-- Q4. How many purchases and how much revenue in each season?
SELECT season,
       COUNT(*) AS purchases,
       SUM(purchase_amount) AS revenue
FROM customer
GROUP BY season
ORDER BY revenue DESC;

-- Q5. What is the average review rating for each category?
SELECT category,
       ROUND(AVG(review_rating)::numeric, 2) AS avg_rating
FROM customer
GROUP BY category
ORDER BY avg_rating DESC;

-- Q6. How many customers are over 60?
SELECT COUNT(*) AS customers_over_60
FROM customer
WHERE age > 60;

-- Q7. Which states have more than 80 purchases?
SELECT location,
       COUNT(*) AS purchases
FROM customer
GROUP BY location
HAVING COUNT(*) > 80
ORDER BY purchases DESC;

-- Q8. Which items have an average rating above 3.8?
SELECT item_purchased,
       ROUND(AVG(review_rating)::numeric, 2) AS avg_rating
FROM customer
GROUP BY item_purchased
HAVING AVG(review_rating) > 3.8
ORDER BY avg_rating DESC;

-- Q9. How many purchases fall in each spending level (Low / Medium / High)?
SELECT CASE
         WHEN purchase_amount < 40 THEN 'Low'
         WHEN purchase_amount < 80 THEN 'Medium'
         ELSE 'High'
       END AS spend_level,
       COUNT(*) AS purchases
FROM customer
GROUP BY 1
ORDER BY purchases DESC;

-- Q10. Do subscribers spend more than non-subscribers?
SELECT subscription_status,
       COUNT(*) AS customers,
       ROUND(AVG(purchase_amount), 2) AS avg_spend,
       SUM(purchase_amount) AS total_revenue
FROM customer
GROUP BY subscription_status;
-- Q11. What is the average purchase amount for each payment method?
SELECT payment_method,
       COUNT(*) AS purchases,
       ROUND(AVG(purchase_amount), 2) AS avg_spend
FROM customer
GROUP BY payment_method
ORDER BY avg_spend DESC;

-- Q12. Which 10 states generate the most revenue?
SELECT location,
       SUM(purchase_amount) AS revenue
FROM customer
GROUP BY location
ORDER BY revenue DESC
LIMIT 10;

-- Q13. How much revenue does each age group contribute?
SELECT age_group,
       COUNT(*) AS purchases,
       SUM(purchase_amount) AS revenue
FROM customer
GROUP BY age_group
ORDER BY revenue DESC;

