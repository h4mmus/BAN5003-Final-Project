-- Stage 1 sample pull. Run this SELECT for the proposal's row count.
SELECT
    g.app_id,
    g.game_title,
    g.ai_disclosed,
    r.positive_reviews,
    r.negative_reviews,
    r.total_reviews,
    ROUND(100.0 * r.positive_reviews / r.total_reviews, 2) AS pct_positive,
    COUNT(*) OVER () AS rows_returned
FROM steam_store_pages AS g
JOIN steam_review_summary AS r
    ON r.app_id = g.app_id
WHERE r.total_reviews >= 200
ORDER BY g.ai_disclosed DESC, g.game_title;

-- Each game receives equal weight within its group.
SELECT
    g.ai_disclosed,
    COUNT(*) AS game_count,
    ROUND(AVG(100.0 * r.positive_reviews / r.total_reviews), 2)
        AS avg_pct_positive
FROM steam_store_pages AS g
JOIN steam_review_summary AS r
    ON r.app_id = g.app_id
WHERE r.total_reviews >= 200
GROUP BY g.ai_disclosed
ORDER BY g.ai_disclosed DESC;
