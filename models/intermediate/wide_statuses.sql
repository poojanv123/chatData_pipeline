
-- models/pivoted_statuses.sql

{% set statuses = ['sent', 'delivered', 'read', 'failed', 'deleted'] %}

{% set status_max = {} %}

{% if execute %}
  {% set max_occ_query %}
    SELECT status, MAX(cnt) AS max_occ
    FROM (
      SELECT statuses_message_id, status, COUNT(*) AS cnt
      FROM {{ ref('stg_statuses') }}
      GROUP BY statuses_message_id, status
    )
    GROUP BY status
  {% endset %}

  {% set max_occ_result = run_query(max_occ_query) %}
  {% for row in max_occ_result.rows %}
    {% do status_max.update({row[0]: row[1] | int}) %}
  {% endfor %}
{% endif %}

WITH numbered AS (
  SELECT
    *,
    ROW_NUMBER() OVER (
      PARTITION BY statuses_message_id, status
      ORDER BY statuses_inserted_at DESC
    ) AS occurrence
  FROM {{ ref('stg_statuses') }}
)

SELECT
  statuses_message_id

  {% for status in statuses %}
    {% set max_for_status = status_max.get(status, 1) %}
    {% for i in range(1, max_for_status + 1) %}
      , MAX(CASE WHEN status = '{{ status }}' AND occurrence = {{ i }} THEN 1 END)
        AS {{ status }}_flag_{{ i }}
      , MAX(CASE WHEN status = '{{ status }}' AND occurrence = {{ i }} THEN statuses_inserted_at END)
        AS {{ status }}_time_{{ i }}
      , MAX(CASE WHEN status = '{{ status }}' AND occurrence = {{ i }} THEN status_id END)
        AS {{ status }}_status_id_{{ i }}
    {% endfor %}
  {% endfor %}

FROM numbered
GROUP BY statuses_message_id
