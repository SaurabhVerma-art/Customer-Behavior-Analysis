-- ===============================================================================================================================================
--                                           Customer Behavior Analysis 
-- ========================================================================================================================================
create database customer_behavior_db;
use customer_behavior_db;

select * from customers; 

-- 1. Which product categories contribute the most to overall revenue?

select category,
	   sum(purchase_amount) as total_revenue
from customers
group by category 
order by total_revenue desc; 

-- 2. How does customer age influence spending behavior?

select 
	  case 
          when age <= 30 then 'Young'
          when age between 31 and 50 then 'Middle Age'
          else 'Senior'
	  end as age_group,
      avg(purchase_amount) as avg_spend
from customers
group by age_group 
order by avg_spend desc; 

-- 3. Which location generate the highest revenue and show higher spending patterns?

select location, 
	   sum(purchase_amount) as total_revenue,
       avg(purchase_amount) as avg_spend
from customers
group by location
order by total_revenue desc; 

-- 4. How does gender impact average spending and total contribution?

select gender,
       count(*) as total_orders, 
	   sum(purchase_amount) as total_revenue,
       avg(purchase_amount) as avg_spend
from customers
group by gender;

-- 5. What is the impact of subscription status on customer spending and repeat purchases?

Select subscription_status,
       avg(purchase_amount) as avg_spend,
       sum(previous_purchases) as avg_repeat_purchases
from customers
group by subscription_status; 

-- 6. How does purchase frequency relate to customer spending behavior?

select frequency_of_purchases,
       count(*) as total_customers,
	   avg(purchase_amount) as avg_spend
from customers
group by frequency_of_purchases
order by avg_spend desc; 

-- 7. What is the combined impact of discounts and promo codes on purchase amount?

select discount_applied,
	   promo_code_used,
       count(*) as total_orders,
       avg(purchase_amount) as avg_spend
from customers
group by discount_applied, promo_code_used;
	   
-- 8. Rank customers based on total spending to identify top contributors

select customer_id, 
	   sum(purchase_amount) as total_spent,
       rank() over (order by sum(purchase_amount) desc) as rank_by_spend
from customers
group by customer_id; 

-- 9. Compare each transaction with the average spending of its category. 

select customer_id, 
	   category, 
       purchase_amount,
       avg(purchase_amount) over (partition by category) as category_avg
from customers; 

-- 10. Segment customers into spending groups using quartiles. 

select customer_id, 
       purchase_amount,
       ntile(4) over (order by purchase_amount desc) as spending_segement
from customers; 


-- **************************************************************END**********************************************************************************
