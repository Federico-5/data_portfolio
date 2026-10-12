-- Wine Retail Database: analytical queries
-- Revenue = subtotal + tax_amount on completed sales (cancelled, pending and refunded orders excluded).
USE wine_retail;

-- Q1. Which sales channel drives the business? (store vs. online vs. phone)
SELECT channel,
       COUNT(*)                                   AS orders,
       ROUND(SUM(subtotal + tax_amount), 2)       AS revenue,
       ROUND(AVG(subtotal + tax_amount), 2)       AS avg_order_value,
       ROUND(100 * SUM(subtotal + tax_amount) /
             SUM(SUM(subtotal + tax_amount)) OVER (), 1) AS pct_of_revenue
FROM Sale
WHERE status = 'completed'
GROUP BY channel
ORDER BY revenue DESC;

-- Q2. Monthly revenue in 2025 with month-over-month growth (window function)
WITH monthly AS (
    SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month,
           SUM(subtotal + tax_amount)      AS revenue
    FROM Sale
    WHERE status = 'completed' AND YEAR(sale_date) = 2025
    GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
)
SELECT month,
       ROUND(revenue, 2) AS revenue,
       ROUND(100 * (revenue - LAG(revenue) OVER (ORDER BY month))
                 / LAG(revenue) OVER (ORDER BY month), 1) AS mom_growth_pct
FROM monthly
ORDER BY month;

-- Q3. Top 10 wines by revenue, with category and origin
SELECT w.wine_id, w.producer, w.vintage, wc.category_name, r.region_name, c.country_name,
       SUM(ws.quantity)                         AS bottles_sold,
       ROUND(SUM(ws.quantity * ws.unit_price), 2) AS revenue
FROM WineSale ws
JOIN Sale s          ON s.order_id = ws.order_id AND s.status = 'completed'
JOIN Wine w          ON w.wine_id = ws.wine_id
JOIN WineCategory wc ON wc.wine_category_id = w.wine_category_id
JOIN Region r        ON r.region_id = w.region_id
JOIN Country c       ON c.country_id = r.country_id
GROUP BY w.wine_id, w.producer, w.vintage, wc.category_name, r.region_name, c.country_name
ORDER BY revenue DESC
LIMIT 10;

-- Q4. Revenue by store location (store -> address -> zip -> city)
SELECT st.store_id, ci.city_name,
       COUNT(*)                             AS orders,
       ROUND(SUM(s.subtotal + s.tax_amount), 2) AS revenue
FROM Sale s
JOIN Store st   ON st.store_id = s.store_id
JOIN Address a  ON a.address_id = st.address_id
JOIN ZipCode z  ON z.zip_code_id = a.zip_code_id
JOIN City ci    ON ci.city_id = z.city_id
WHERE s.status = 'completed'
GROUP BY st.store_id, ci.city_name
ORDER BY revenue DESC;

-- Q5. Inventory below its reorder threshold, by store (the shared online/in-store stock)
SELECT i.store_id,
       COUNT(*)                         AS skus_below_threshold,
       SUM(i.reorder_quantity)          AS bottles_to_reorder
FROM Inventory i
WHERE i.quantity_on_hand < i.quantity_threshold
GROUP BY i.store_id
ORDER BY skus_below_threshold DESC;

-- Q6. Subscription plans: active members and normalized monthly recurring revenue
SELECT sp.plan_name, sp.pricing_schedule, sp.pricing,
       SUM(csp.status = 'active')       AS active_members,
       ROUND(SUM(csp.status = 'active') * sp.pricing /
             CASE sp.pricing_schedule WHEN 'Quarterly' THEN 3 ELSE 1 END, 2) AS monthly_recurring_revenue
FROM SubscriptionPlan sp
LEFT JOIN CustomerSubscriptionPlan csp ON csp.subscription_plan_id = sp.subscription_plan_id
GROUP BY sp.subscription_plan_id, sp.plan_name, sp.pricing_schedule, sp.pricing
ORDER BY monthly_recurring_revenue DESC;

-- Q7. Payment method mix (share of payment volume)
SELECT pm.payment_type,
       COUNT(*)                         AS payments,
       ROUND(SUM(p.amount), 2)          AS total_amount,
       ROUND(100 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct_of_payments
FROM Payment p
JOIN PaymentMethod pm ON pm.payment_method_id = p.payment_method_id
GROUP BY pm.payment_type
ORDER BY payments DESC;

-- Q8. Refund exposure by channel: refunded dollars as a share of completed + refunded revenue
SELECT s.channel,
       ROUND(SUM(CASE WHEN s.status IN ('completed','refunded') THEN s.subtotal + s.tax_amount END), 2) AS gross_revenue,
       ROUND(SUM(r.refund_amount), 2)   AS refunded,
       ROUND(100 * SUM(r.refund_amount) /
             SUM(CASE WHEN s.status IN ('completed','refunded') THEN s.subtotal + s.tax_amount END), 1) AS refund_pct
FROM Sale s
LEFT JOIN `Return` r ON r.order_id = s.order_id
GROUP BY s.channel
ORDER BY refund_pct DESC;

-- Q9. Top 10 customers by lifetime spend, ranked (window function)
SELECT RANK() OVER (ORDER BY SUM(s.subtotal + s.tax_amount) DESC) AS spend_rank,
       c.customer_id, c.first_name, c.last_name,
       COUNT(*)                                  AS orders,
       ROUND(SUM(s.subtotal + s.tax_amount), 2)  AS lifetime_spend
FROM Customer c
JOIN Sale s ON s.customer_id = c.customer_id AND s.status = 'completed'
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY spend_rank
LIMIT 10;

-- Q10. Average review rating by wine category (only categories with 100+ reviews)
SELECT wc.category_name,
       COUNT(*)                  AS reviews,
       ROUND(AVG(rv.rating), 2)  AS avg_rating
FROM Review rv
JOIN Wine w          ON w.wine_id = rv.wine_id
JOIN WineCategory wc ON wc.wine_category_id = w.wine_category_id
GROUP BY wc.category_name
HAVING COUNT(*) >= 100
ORDER BY avg_rating DESC;
