SELECT * FROM eccommerce;
#1 How many of each products where sold and what was the amount of each product sold?
SELECT Product,SUM(Quantity) AS total_units_sold, SUM(Quantity *UnitPrice) AS total_sales_amount FROM eccommerce
GROUP BY Product;

#2 Which referral source had the highest sales ?
SELECT ReferralSource,SUM(Quantity *UnitPrice) AS total_sales FROM eccommerce
GROUP BY ReferralSource
ORDER BY total_sales DESC;

#3 Which payment method did customers used the most for purchase?
SELECT PaymentMethod,COUNT(*) AS most_used_method FROM eccommerce
GROUP BY PaymentMethod
ORDER BY most_used_method DESC;

#4 How many ecommerce orders where cancelled,pending returned delivered? 
SELECT OrderStatus, COUNT(*) AS order_status FROM eccommerce
GROUP BY OrderStatus;
#4
SELECT OrderStatus, COUNT(*) AS order_status FROM eccommerce
WHERE OrderStatus IN ('Cancelled','Pending','Returned','Delivered')
GROUP BY OrderStatus
ORDER BY order_status DESC;

SELECT 
SUM(CASE WHEN OrderStatus ='Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
SUM(CASE WHEN OrderStatus ='Pending' THEN 1 ELSE 0 END) AS pending_orders,
SUM(CASE WHEN OrderStatus ='Returned' THEN 1 ELSE 0 END) AS returned_orders,
SUM(CASE WHEN OrderStatus ='Delivered' THEN 1 ELSE 0 END) AS delivered_orders
FROM eccommerce;
