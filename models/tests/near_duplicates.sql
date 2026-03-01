WITH lagged AS (
  SELECT
    message_id,
    content,
    messages_inserted_at,
    LAG(messages_inserted_at) OVER (
      PARTITION BY content
      ORDER BY messages_inserted_at
    ) AS prev_inserted_at
  FROM {{ ref('joined_table') }}
  where content is not null and messages_inserted_at is not null
)

SELECT
  *,
  TIMESTAMP_DIFF(messages_inserted_at, prev_inserted_at, SECOND) AS diff_seconds
FROM lagged
WHERE prev_inserted_at IS NOT NULL
  AND TIMESTAMP_DIFF(messages_inserted_at, prev_inserted_at, SECOND) <= 120
ORDER BY content, messages_inserted_at
