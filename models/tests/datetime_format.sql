select message_id from  {{ ref('joined_table') }} where messages_inserted_at is null
