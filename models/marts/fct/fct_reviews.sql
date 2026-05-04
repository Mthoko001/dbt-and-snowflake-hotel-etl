{{
  config(
    materialized = 'incremental',
    on_schema_change = 'fail'
  ) 
}}

WITH stg_reviews AS (

    -- Base review events from staging
    SELECT
        listing_id,
        review_date,
        reviewer_name,
        review_text,
        review_sentiment
    FROM
        {{ ref('stg_reviews') }}
    WHERE
        review_text IS NOT NULL

)

SELECT
    listing_id,
    review_date,
    reviewer_name,
    review_text,
    review_sentiment,

    -- Each row represents one review event
    1 AS review_count

FROM
    stg_reviews

{% if is_incremental() %}
  -- Only load new reviews on incremental runs
  WHERE review_date > (
      SELECT COALESCE(MAX(review_date), '1900-01-01')
      FROM {{ this }}
  )
{% endif %}