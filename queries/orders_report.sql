SELECT 
    u.name, 
    COUNT(o.id) as order_count, 
    SUM(o.amount) as total_spent 
FROM users u 
JOIN orders o ON u.id = o.user_id 
GROUP BY u.name 
ORDER BY total_spent DESC;
