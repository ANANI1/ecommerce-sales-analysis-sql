---===========================
--- 1.) Combien de commandes ?
--- Total_number of oders
---===========================
select 
      count(*) as total_orders
from orders;

---=================================
--- 2.) Combien de clients ?
--- Total number of unique customers
---=================================
select
      count(distinct customer_unique_id) as total_customers
from customers;

---===========================
--- 3.) Combien de produits ?
--- Total number of product
---===========================
select 
      count(*) as total_product
from products;

---===========================
--- 4.) Combient de paiement ?
--- Total number of paiement
---===========================
select
     count(*) as total_payment
from payments;







