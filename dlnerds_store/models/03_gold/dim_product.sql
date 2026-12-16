{{
    config(
        grants = {
            '+select': ['data scientist']
        },
        pre_hook = "
            CREATE TABLE IF NOT EXISTS audit_log (
                model_name TEXT,
                run_time TIMESTAMP,
                status TEXT
            );

            INSERT INTO audit_log (
                model_name,
                run_time,
                status
            )
            VALUES (
                '{{ this.name }}',
                CURRENT_TIMESTAMP,
                'started'
            );
        ",
        post_hook = "
            INSERT INTO audit_log (
                model_name,
                run_time,
                status
            )
            VALUES (
                '{{ this.name }}',
                CURRENT_TIMESTAMP,
                'completed'
            );
        "
    )
}}

{% set tiers = [
    {'name': 'low', 'min': 0,  'max': 29.99},
    {'name': 'medium', 'min': 30, 'max': 59.99},
    {'name': 'high', 'min': 60, 'max': 199.99}
] %}

WITH cte_read_product AS (
SELECT
    id,
    name,
    code,
    category,
    price,
    currency,
    color,
    created_at,
    updated_at
FROM {{ ref('product_cleaned') }}
),

cte_transform_product AS (
SELECT
    id,
    name,
    code,
    category,
    price,
    currency,
    CASE
        {% for tier in tiers %}
        WHEN price
            BETWEEN {{ tier.min }}
            AND {{ tier.max }}
            THEN '{{ tier.name }}'
        {% endfor %}
        ELSE NULL
    END AS tier,
    color,
    created_at,
    updated_at
FROM cte_read_product
)

SELECT * FROM cte_transform_product