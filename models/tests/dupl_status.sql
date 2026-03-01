select message_id from {{ ref('joined_table') }} where sent_flag_2 is not null or delivered_flag_2 is not null or read_flag_2 is not null
