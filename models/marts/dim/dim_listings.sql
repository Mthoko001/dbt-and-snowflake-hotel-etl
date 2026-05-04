WITH stg_listings AS (

  SELECT
    *
  FROM
    {{ ref('stg_listings') }}

)

SELECT
  listing_id,
  listing_name,
  room_type,

  -- Ensure minimum nights is at least 1
  CASE
    WHEN minimum_nights = 0 THEN 1
    ELSE minimum_nights
  END AS minimum_nights,

  host_id,

  -- Convert price from string to numeric for analytics
  REPLACE(price_str, '$')::NUMBER(10, 2) AS price_usd,

  created_at,
  updated_at
FROM
  stg_listings