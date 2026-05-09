---============================
--- 1.) Chiffre d'affaire total
--- Total revenue
---=============================
select 
     round(sum(payment_value), 2) as total_revenu
from payments;

---====================================
--- 2.) Nombre total de commandes payés
---====================================
select 
     count(distinct order_id) as total_orders
from payments;

---=================
--- 3.) Panier moyen
---=================
select 
     round(sum(payment_value) / count(distinct order_id), 2) as average_order_value
from payments;

---=====================
--- 4.) Revenue par mois
---=====================
select
      date_trunc('month', o.order_purchase_timestamp::timestamp) as month,
	  round(sum(p.payment_value), 2) as revenue
from orders o
join payments p on o.order_id = p.order_id
group by month
order by month;

---=================================
--- 5.) Nombre de commandes par mois
---=================================
select 
     date_trunc('month', order_purchase_timestamp::timestamp) as month,
	 count(*) as total_orders
from orders
group by month
order by month;
	 












