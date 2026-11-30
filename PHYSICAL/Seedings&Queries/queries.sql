-- Shows all available products
SELECT product_model
FROM products 
WHERE product_status = 'Available';

-- Shows the total count of every order_status
SELECT
   COUNT(order_id) AS Total_Orders,
   order_status AS Status
FROM vw_customer_orders
GROUP BY order_status;

-- Shows the top 3 location where most orders are placed 
SELECT TOP 3
   COUNT(order_id) AS Total_Orders,
   Address AS Location
FROM vw_customer_orders
GROUP BY Address;

-- Shows the top 5 most used discount vouchers
SELECT TOP 5
   COUNT(Coupon_Used) AS Total_usage,
   Coupon_Name AS Coupon
FROM vw_customer_orders
GROUP BY Coupon_Name;

-- Shows the product that has a quantity greater than the average product quantity 
SELECT 
product_model AS 'Product Name',
product_quantity AS 'Product Quantity'
FROM products 
WHERE product_quantity > (
  SELECT AVG(product_quantity)
  FROM products
) ORDER BY product_quantity DESC;

-- shows the Shopname and the total number of products that is in stock
SELECT 
   s.storename AS 'Shop',
   COUNT(p.id) AS 'Total Products Listed'
FROM products AS p
JOIN sellers AS s ON s.id = p.seller_id
WHERE p.product_quantity > 0
GROUP BY s.id, s.storename;

-- Shows the Top 10 product with the highest rating 
SELECT TOP 10 
   Model,
   AVG(Product_Rating) AS Rating 
FROM vw_product_ratings
GROUP BY Model
ORDER BY AVG(Product_Rating) DESC;

-- Shows the top 3 customer with the highest value of expenses 
WITH CustomerHighestExpenses AS(
  SELECT 
     c.id AS Customer_ID,
     DENSE_RANK() OVER (ORDER BY SUM(final_discounted_price) DESC) AS Ranking,
     SUM(final_discounted_price) AS Total_Expenses
  FROM order_details AS od
  LEFT JOIN orders AS o ON o.id = od.order_id
  LEFT JOIN customers AS c ON c.id = o.customer_id
  GROUP BY c.id
)
SELECT TOP 3
   Ranking,
   Customer_ID,
   Total_Expenses 
FROM CustomerHighestExpenses;

-- Calling the Stored procedure 
EXEC dbo.RequestOrder
    @p_user_id = 1,
    @p_product_id = 1,
    @p_location_id = 1,
    @p_qty = 1,
    @p_discount_id = 1,
    @p_price_at_order = 499.99,
    @p_payment_type = 'Credit Card',
    @p_delivery_type = 'House Delivery',
    @p_final_discounted_price = 569.99;
