{% snapshot scd_raw_hosts %}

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
    id,
    name,
    is_superhost,
    created_at,
    updated_at
FROM
    AIRBNB.RAW.RAW_HOSTS

{% endsnapshot %}