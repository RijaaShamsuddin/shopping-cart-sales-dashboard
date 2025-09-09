--KPI #1 Sales by Product Name
select top 10 p.product_name ,sum(s.total_price) as sales_by_product_name
from sales as s
inner join products as p
on s.product_id = p.product_id
group by p.product_name 
order by sales_by_product_name DESC

--KPI #2 Sales by State
select c.state, sum(s.total_price) as sales_by_state
from customers as c
inner join orders as o 
on c.customer_id = o.customer_id
inner join sales as s
on s.order_id = o.order_id 
group by c.state 
order by sales_by_state desc

--KPI #3 Revenue by Customer
select top 5 c.customer_name, sum(s.total_price) as Revenue_by_customer
from customers as c
inner join orders as o
on o.customer_id = c.customer_id
inner join sales as s 
on o.order_id = s.order_id
group by c.customer_name
order by Revenue_by_customer Desc

--Final Table
WITH TEMP_TABLE AS (
    SELECT 
        -- From products
        p.product_ID,
        p.product_type,
        p.product_name,
        p.size,
        p.colour,
        p.price,
        p.quantity,
        p.description,

        -- From sales (excluding product_id to avoid duplication)
        s.sales_id,
        s.price_per_unit,
        s.quantity AS sale_quantity,
        s.total_price,

        -- From orders
		o.order_id,
        o.payment,
        o.order_date,
        o.delivery_date,

        -- From customers
        c.customer_id,
        c.customer_name,
        c.gender,
        c.age,
        c.home_address,
        c.zip_code,
        c.city,
        c.state,
        c.country

    FROM products AS p
    INNER JOIN sales AS s ON s.product_id = p.product_ID
    INNER JOIN orders AS o ON o.order_id = s.order_id
    INNER JOIN customers AS c ON c.customer_id = o.customer_id
)
SELECT * 
INTO Final_Table
FROM TEMP_TABLE;
