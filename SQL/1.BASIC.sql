-- select customer_id,customer_city from raw.customers;

-- --Limit
-- select customer_id,customer_city from raw.customers limit 5;

-- --skipping rows (pagination)
-- select customer_id,customer_city from raw.customers limit 20 offset 0;

--Aliases
-- SELECT customer_id as "ID" from raw.customers;

--DISTINCT
-- SELECT DISTINCT customer_state FROM RAW.CUSTOMERS;

-- SELECT DISTINCT customer_state, CUSTOMER_CITY FROM RAW.CUSTOMERS;

--fILTERING
-- SELECT * 
-- FROM RAW.CUSTOMERS 
-- WHERE CUstomer_state = 'SP';

-- select distinct order_status from raw.orders;
-- select  * from raw.orders where order_status='delivered';

-- select * from raw.order_reviews where review_score NOT in (5,4,3);

-- select * from raw.order_items where price between 50 and 100;

-- select * from raw.orders where order_purchase_timestamp between '2018-01-01' and '2018-12-31';

-- select * from raw.orders where order_delivered_customer_date is null ;

-- select * from raw.order_items order by price desc;

--questions
select * from raw.sellers limit 5;

select seller_id,seller_city,seller_state from raw.sellers limit 10;

select 
customer_id "Customer ID",
customer_city as "City"
from raw.customers limit 7 offset 20;

select Distinct payment_type from raw.order_payments;

select Distinct product_category_name from raw.products;

select Distinct seller_state,seller_city from raw.sellers;


select order_id,order_purchase_timestamp from raw.orders where order_status = 'canceled';

select * from raw.order_items where price > 500 and freight_value <15;

select * from raw.orders where order_status not in ('delivered','shipped');

select * from raw.customers where customer_city ilike 'rio%';
select * from raw.customers where customer_city ilike '%sao%';

select * from raw.order_reviews where review_comment_title is null;

select distinct product_id,price from raw.order_items order by price desc limit 10;

select * from raw.order_reviews where review_score in (5,4) order by review_creation_date desc;

select * from raw.order_items where price between 1000 and 5000;
select order_delivered_customer_date,order_status from raw.orders where order_delivered_customer_date is null and not order_status = 'canceled';

select distinct customer_city from raw.customers where customer_city ilike 's%' OR customer_city ILIKE 'R%' LIMIT 10;

SELECT * FROM RAW.ORDER_REVIEWS WHERE REVIEW_SCORE IN (1,5) AND REVIEW_COMMENT_MESSAGE IS NOT NULL ORDER BY REVIEW_CREATION_DATE DESC LIMIT 10;

SELECT DISTINCT ORDER_STATUS FROM RAW.ORDERS WHERE ORDER_STATUS NOT IN ('delivered','SHIPPED')

