---=======================
--- Total delivered orders
---=======================
select 
    count(*) as total_delivered
from orders
where order_status = 'delivered';

---==========================
--- Delais moyen de livraison
---==========================
select 
    avg(
           order_delivered_customer_date::timestamp
		    - order_purchase_timestamp::timestamp
	) as temp_moyen_de_livraison
from orders;

---==========================
--- Taux de livraison à temps
---==========================
select
       count(*) filter (
            where order_delivered_customer_date::timestamp
			  <= order_estimated_delivery_date::timestamp
	   ) * 100.0 / count(*) as taux_livraison_a_temps
from orders
where order_status = 'delivered';

---=====================
--- Retards de livraison
---=====================
select
    count(*) filter (
        where order_delivered_customer_date::timestamp
		 > order_estimated_delivery_date::timestamp
	) as retard_livraison,

	count(*) as total_order
from orders
where order_status = 'delivered';
