/*Using a window function to sum completions region-wide and then rank the results*/
WITH constr_tot AS (
    SELECT
        SUBSTRING("Month", 1, 4) AS year_,"Region 2025" AS region,
        SUM("New dwellings (No.) Building completions") AS tot_new_completions
    FROM new_buildings
    GROUP BY year_, region
)
SELECT
    year_, region, tot_new_completions,
    DENSE_RANK() OVER (
        PARTITION BY region
        ORDER BY tot_new_completions
    ) AS rank_final
FROM constr_tot;