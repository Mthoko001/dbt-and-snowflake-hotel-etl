WITH stg_hosts AS (

    -- Read cleaned, technical host data from the staging layer
    SELECT
        *
    FROM
        {{ ref('stg_hosts') }}

)

SELECT
    host_id,

    -- Normalize host names:
    -- - Remove leading and trailing spaces
    -- - Replace NULLs with a business-friendly default
    NVL(TRIM(host_name), 'Anonymous') AS host_name,

    is_superhost,

    created_at,
    updated_at
FROM
    stg_hosts