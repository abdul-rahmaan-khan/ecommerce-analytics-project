-- ============
-- RFM ANALYSIS
-- ============

WITH rfm_base AS (
    SELECT
        customer_id,

        DATEDIFF(
            (SELECT MAX(invoice_date) FROM ecommerce_transactions),
            MAX(invoice_date)
        ) AS recency,

        COUNT(DISTINCT invoice_no) AS frequency,

        ROUND(SUM(quantity * unit_price), 2) AS monetary
    FROM ecommerce_transactions
    WHERE quantity > 0
      AND customer_id IS NOT NULL
    GROUP BY customer_id
),


-- -----------
-- RFM Scoring
-- -----------
rfm_scores AS (
    SELECT
        customer_id,
        recency,
        frequency,
        monetary,

        NTILE(5) OVER (ORDER BY recency DESC) AS r_score,
        NTILE(5) OVER (ORDER BY frequency)     AS f_score,
        NTILE(5) OVER (ORDER BY monetary)      AS m_score
    FROM rfm_base
)


-- ----------------------
-- Final RFM Segmentation
-- ----------------------
SELECT
    customer_id,
    recency,
    frequency,
    monetary,
    r_score,
    f_score,
    m_score,

    CONCAT(r_score, f_score, m_score) AS rfm_segment,

    CASE
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4 THEN 'Champions'
        WHEN r_score >= 3 AND f_score >= 3 THEN 'Loyal Customers'
        WHEN r_score <= 2 AND f_score >= 3 THEN 'At Risk'
        WHEN r_score = 1 THEN 'Lost Customers'
        ELSE 'Potential Customers'
    END AS customer_category
FROM rfm_scores;


SELECT * FROM rfm_analysis;
