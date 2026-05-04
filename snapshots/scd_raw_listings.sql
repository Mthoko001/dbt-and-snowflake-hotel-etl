{% snapshot scd_raw_listings %}

{{ 
  config(
    target_schema = 'DEV',
    unique_key = 'id',
    strategy = 'timestamp',
    updated_at = 'updated_at',
    invalidate_hard_deletes = true
  ) 
}}

SELECT
    *
FROM
    AIRBNB.RAW.RAW_LISTINGS

{% endsnapshot %}