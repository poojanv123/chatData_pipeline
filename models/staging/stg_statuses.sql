with src as (
  select * EXCEPT (_airbyte_raw_id, _airbyte_extracted_at, _airbyte_meta,_airbyte_generation_id,id,uuid,inserted_at,updated_at,message_id,message_uuid),
  statuses.message_id as statuses_message_id,
  statuses.message_uuid as statuses_message_uuid,
  statuses.id as status_id,
  statuses.uuid as status_uuid, 
  SAFE.PARSE_TIMESTAMP('%m/%d/%Y %H:%M:%S', statuses.inserted_at) AS statuses_inserted_at,
  SAFE.PARSE_TIMESTAMP('%m/%d/%Y %H:%M:%S', statuses.updated_at) AS statuses_updated_at
 from {{ source('chatData', 'Statuses') }}
)

select *
from src
