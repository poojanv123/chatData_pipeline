select message_id from {{ ref('joined_table') }} where (sent_status_id_1 is null or delivered_status_id_1 is null or read_status_id_1 is null) and (failed_status_id_1 is null)
