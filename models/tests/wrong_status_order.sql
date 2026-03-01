SELECT
  message_id
from {{ ref('joined_table') }}
where sent_time_1 > delivered_time_1 or delivered_time_1 > read_time_1 or sent_time_1 > read_time_1
