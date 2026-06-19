use [Final project Route];

CREATE VIEW Sales  AS
SELECT * FROM [Sales 2017]
UNION ALL
SELECT * FROM [Sales 2018];

select top 5 yearly_income, first_name
from Customers
order by yearly_income;

select customer_country,
	count(customer_id) as 'total customer'
from customers
group by customer_country;


select  top 10
		count(transaction_date) as "total transactions",
		Sales.customer_id,
		Customers.first_name
from Customers
join Sales on Customers.customer_id=Sales.customer_id
group by Sales.customer_id,Customers.first_name
order by "total transactions" desc;


select  top 10 product_name, product_retail_price-product_cost as "profit"
from Products
order by profit desc;


select top 10 sum(quantity) as "total quantity",product_name
from Sales
join Products on Sales.product_id=Products.product_id
group by product_name
order by "total quantity" desc ;


select top 10 product_name ,sum(quantity) as "total quantity" 
from Returns
join Products on Products.product_id=Returns.product_id
group by product_name
order by "total quantity" desc ;

SELECT 
store_type,sum(quantity) as "Total quantity of Return"
from 
Stores join Returns
on Returns.store_id=Stores.store_id 
GROUP BY 
store_type 
ORDER BY 
 "Total quantity of Return" desc ;


SELECT 
sales_region,sum( quantity ) as "sum Sales of Region"
from 
Stores
 join Region
on Region.region_id=Stores.region_id
 join Sales
on Sales.store_id=Stores.store_id
GROUP BY 
sales_region 
ORDER BY 
 "sum Sales of Region" desc ;


 SELECT
    st.store_id,
    st.store_name,
    st.store_city,
    st.store_country,
    r.sales_region,
    COALESCE(SUM(s.quantity), 0)          AS total_sold,
    COALESCE(SUM(ret.quantity), 0)        AS total_returned,
    COALESCE(SUM(s.quantity), 0)
        - COALESCE(SUM(ret.quantity), 0)  AS net_units
FROM stores st
LEFT JOIN region r   ON st.region_id    = r.region_id
LEFT JOIN sales s    ON st.store_id     = s.store_id
LEFT JOIN returns ret ON st.store_id    = ret.store_id
GROUP BY st.store_id, st.store_name, st.store_city, st.store_country, r.sales_region
ORDER BY total_sold DESC;


SELECT
    MONTH(transaction_date) AS mon,
    SUM(CASE WHEN YEAR(transaction_date) = 1997 THEN quantity ELSE 0 END) AS sales_1997,
    SUM(CASE WHEN YEAR(transaction_date) = 1998 THEN quantity ELSE 0 END) AS sales_1998,
    SUM(CASE WHEN YEAR(transaction_date) = 1998 THEN quantity ELSE 0 END)
      - SUM(CASE WHEN YEAR(transaction_date) = 1997 THEN quantity ELSE 0 END) AS growth
FROM sales
GROUP BY MONTH(transaction_date)
ORDER BY mon;


SELECT
    p.product_id,
    p.product_name,
    p.product_brand,
    SUM(s.quantity) AS total_sold,
    COALESCE(SUM(r.quantity), 0) AS total_returned,
    CAST(
        ROUND(
            COALESCE(SUM(r.quantity), 0) * 100.0
            / NULLIF(SUM(s.quantity), 0), 2
        )
        AS DECIMAL(10,2)
    ) AS return_rate_pct
FROM products p
LEFT JOIN sales s ON p.product_id = s.product_id
LEFT JOIN returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name, p.product_brand
ORDER BY return_rate_pct DESC;



SELECT
    yearly_income,
    member_card,
    COUNT(*) AS customer_count,
    AVG(CAST(total_children AS INT)) AS avg_children
FROM customers
GROUP BY yearly_income, member_card
ORDER BY yearly_income, member_card;


SELECT
    r.sales_region,
    p.product_brand,
    SUM(s.quantity) AS total_units
FROM sales s
JOIN stores   st ON s.store_id   = st.store_id
JOIN region   r  ON st.region_id = r.region_id
JOIN products p  ON s.product_id = p.product_id
GROUP BY r.sales_region, p.product_brand
ORDER BY r.sales_region, total_units DESC;


SELECT DISTINCT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.member_card,
    c.customer_country
FROM customers c
JOIN sales s ON c.customer_id = s.customer_id
WHERE c.customer_id NOT IN (
    SELECT DISTINCT s2.customer_id
    FROM sales s2
    JOIN returns ret ON s2.product_id = ret.product_id
                     AND s2.store_id  = ret.store_id
);


SELECT
    low_fat,
    recyclable,
    COUNT(*) AS product_count,
    CAST(
        ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2)
        AS DECIMAL(5,2)
    ) AS pct_of_total
FROM products
GROUP BY low_fat, recyclable
ORDER BY low_fat, recyclable;


