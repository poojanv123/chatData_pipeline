select * 
from {{ ref('stg_messages') }} as m
left join
{{ ref('wide_statuses') }} as s
on m.message_id = s.statuses_message_id
