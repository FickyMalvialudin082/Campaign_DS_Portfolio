WITH rfm_raw AS (
    SELECT 
        customer_id,
        CAST(julianday('2026-11-14') - julianday(MAX(transaction_date)) AS INTEGER) AS recency_days,
        COUNT(DISTINCT invoice_id) AS frequency_count,
        ROUND(SUM(amount), 2) AS monetary_value
    FROM transactions
    GROUP BY customer_id
),
rfm_scores AS (
    SELECT 
        customer_id,
        recency_days,
        frequency_count,
        monetary_value,
        NTILE(5) OVER (ORDER BY recency_days DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency_count ASC) AS f_score,
        NTILE(5) OVER (ORDER BY monetary_value ASC) AS m_score
    FROM rfm_raw
)
SELECT 
    customer_id,
    recency_days,
    frequency_count,
    monetary_value,
    r_score,
    f_score,
    m_score,
    (CAST(r_score AS TEXT) || CAST(f_score AS TEXT) || CAST(m_score AS TEXT)) AS rfm_cell,
    CASE 
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
        WHEN r_score >= 3 AND f_score >= 4 THEN 'Loyal Customers'
        WHEN r_score >= 4 AND f_score BETWEEN 2 AND 3 THEN 'Potential Loyalist'
        WHEN r_score <= 2 AND f_score >= 4 THEN 'At Risk'
        WHEN r_score <= 2 AND f_score BETWEEN 2 AND 3 THEN 'Need Attention'
        WHEN r_score = 1 AND f_score = 1 THEN 'Hibernating / Lost'
        ELSE 'Promising / New'
    END AS customer_segment
FROM rfm_scores
ORDER BY monetary_value DESC;
