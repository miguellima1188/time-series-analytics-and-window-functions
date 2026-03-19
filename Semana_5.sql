SELECT 
    DATE(order_purchase_timestamp) as data,
    SUM(payment_value) as faturamento_diario,
    SUM(SUM(payment_value)) OVER (
        ORDER BY DATE(order_purchase_timestamp)
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) as faturamento_acumulado
FROM olist_orders_dataset o
JOIN olist_order_payments_dataset p ON o.order_id = p.order_id
GROUP BY 1
ORDER BY 1;

SELECT price, freight_value 
FROM olist_order_items_dataset 
LIMIT 1000;