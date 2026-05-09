---======================
--- Analyse clients
--- 1.) Nouveau vs Ancien
---======================
select
     case
	     when order_count = 1 then 'Nouveau'
		 else 'Ancien'
	 end as customer_type,
	 count(*) as total_customers
from (
    select 
	    c.customer_unique_id,
		count(o.order_id) as order_count
    from orders o
	join customers c on o.customer_id = c.customer_id
	group by c.customer_unique_id
) t
group by customer_type;

---==========
--- Top ville
---==========
select
     c.customer_city,
	 count(o.order_id) as total_orders
from orders o
join customers c on o.customer_id = c.customer_id
group by c.customer_city
order by total_orders desc
limit 10;

---=========================
--- Top clients par depenses
---=========================
select 
     c.customer_unique_id,
	 round(sum(p.payment_value), 2) as total_depense
from orders o
join customers c on o.customer_id = c.customer_id
join payments p on o.order_id = p.order_id
group by c.customer_unique_id
order by total_depense desc
limit 10;

---======================================
--- Nombre moyen de commandes par clients
---======================================
select 
     round(sum(count_order), 2) as nb_moyen_command_customer
from (
   select
       customer_id,
	   count(*) as count_order
   from orders
   group by customer_id
)t;







