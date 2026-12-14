WITH cte_read_country AS(
SELECT DISTINCT
  Code as country_code,
  Name as country_name

  FROM {{ source('file_system', 'country_raw')}}
), 

cte_cast_country AS(
SELECT
  CAST(country_code AS_STRING) AS country_code,
  CAST(country_name AS_STRING) AS country_name
FROM cte_read_country
)

SELECT * FROM cte_cast_country
