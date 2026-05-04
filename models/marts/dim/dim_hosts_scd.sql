WITH host_history AS (

    SELECT
        id                AS host_id,
        name              AS host_name,
        is_superhost,
        dbt_valid_from,
        dbt_valid_to
    FROM
        {{ ref('scd_raw_hosts') }}
)

SELECT
    host_id,
    host_name,
    is_superhost,
    dbt_valid_from   AS valid_from,
    dbt_valid_to     AS valid_to,

    -- Convenience flag for current record
    CASE
        WHEN dbt_valid_to IS NULL THEN true
        ELSE false
    END AS is_current
FROM
    host_history;