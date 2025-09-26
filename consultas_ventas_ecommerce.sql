--Clientes
--Top 10 clientes con total de ventas registradas
select c.customer_id, round(sum(s.total_amount),2) as ingreso_total from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
left join `sales-ecommerce-europa.sales_ecommerce_europa852.customers` c
on s.customer_id = c.customer_id
group by c.customer_id
order by ingreso_total desc
limit 10;

--Segmentación de clientes
select count(s.sale_id) as cant_ventas, s.customer_id,
CASE
WHEN count(s.sale_id) <= 1 THEN 'Clientes nuevos'
WHEN count(s.sale_id) <= 4 THEN 'Clientes ocasionales'
else 'Clientes frecuentes'
end as Segmento_cliente
from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
left join `sales-ecommerce-europa.sales_ecommerce_europa852.customers` c
on s.customer_id=c.customer_id
group by s.customer_id
order by cant_ventas desc;

--Ventas
--Ventas mensuales 
select extract(MONTH from sale_date) as mes, round(sum(s.total_amount),2) as total_mensual
from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
group by mes;

--Ticket promedio por mes 
select extract(MONTH from sale_date) as mes, round(AVG(s.total_amount),2) as total_mensual
from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
group by mes;

--Campañas
--Campañas que aportaron mayor volumen de ventas
select ROUND(SUM(s.total_amount),2) AS TOTAL_VENTAS, COUNT(s.total_amount) AS CANT_VENTAS,
case
when s.sale_date between '2025-04-01' AND '2025-04-07' THEN 'Spring Flash Sale'
when s.sale_date between '2025-04-08' AND '2025-04-15' THEN 'Easter Promotion'
when s.sale_date between '2025-05-01' AND '2025-05-09' THEN "Mother's Day Campaign"
when s.sale_date between '2025-05-10' AND '2025-05-19' THEN 'Mid-Season Clearance'
when s.sale_date between '2025-05-20' AND '2025-05-31' THEN 'TIVA Week'
when s.sale_date between '2025-06-01' AND '2025-06-09' THEN 'June Price Drop'
when s.sale_date between '2025-06-10' AND '2025-06-17' THEN 'Earlv Summer Deals'
else 'Sin campaña'
end as TOTAL_CAMPAIGN
 from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
 group by TOTAL_CAMPAIGN
 HAVING TOTAL_CAMPAIGN <> 'Sin campaña'
 ORDER BY CANT_VENTAS DESC;


--Productos que tuvieron más éxito dentro de campañas.
select ROUND(SUM(s.total_amount),2) AS TOTAL_VENTAS, COUNT(s.total_amount) AS CANT_VENTAS,p.product_name,
case
when s.sale_date between '2025-04-01' AND '2025-04-07' THEN 'Spring Flash Sale'
when s.sale_date between '2025-04-08' AND '2025-04-15' THEN 'Easter Promotion'
when s.sale_date between '2025-05-01' AND '2025-05-09' THEN "Mother's Day Campaign"
when s.sale_date between '2025-05-10' AND '2025-05-19' THEN 'Mid-Season Clearance'
when s.sale_date between '2025-05-20' AND '2025-05-31' THEN 'TIVA Week'
when s.sale_date between '2025-06-01' AND '2025-06-09' THEN 'June Price Drop'
when s.sale_date between '2025-06-10' AND '2025-06-17' THEN 'Earlv Summer Deals'
else 'Sin campaña'
end as TOTAL_CAMPAIGN
 from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
 left join `sales-ecommerce-europa.sales_ecommerce_europa852.salesitem` i
 on s.sale_id = i.sale_id
 left join `sales-ecommerce-europa.sales_ecommerce_europa852.products` p
 on i.product_id = p.product_id
 group by p.product_name, TOTAL_CAMPAIGN
 HAVING TOTAL_CAMPAIGN <> 'Sin campaña'
 ORDER BY TOTAL_CAMPAIGN DESC, CANT_VENTAS DESC;

 --Productos más vendidos por categoría.
select count(s.total_amount) as cant_producto, p.product_name, p.category 
from `sales-ecommerce-europa.sales_ecommerce_europa852.Sales` s
 left join `sales-ecommerce-europa.sales_ecommerce_europa852.salesitem` i
 on s.sale_id = i.sale_id
  left join `sales-ecommerce-europa.sales_ecommerce_europa852.products` p
 on i.product_id = p.product_id
 GROUP BY p.category, p.product_name
 ORDER BY category, cant_producto desc;


