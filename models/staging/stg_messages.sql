with src as (
  select * EXCEPT(_airbyte_raw_id, _airbyte_extracted_at, _airbyte_meta,_airbyte_generation_id,id, uuid,inserted_at,updated_at),
  messages.id as message_id,
  messages.uuid as message_uuid,
  SAFE.PARSE_TIMESTAMP('%m/%d/%Y %H:%M:%S', messages.inserted_at) AS messages_inserted_at,
  SAFE.PARSE_TIMESTAMP('%m/%d/%Y %H:%M:%S', messages.updated_at) AS messages_updated_at
  from {{ source('chatData', 'Messages') }}
)

select *
from src
