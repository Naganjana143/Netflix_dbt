with source_tags as (select * from {{ source('raw','tags') }})

select userid,
movieid	,
tag	,
CAST(timestamp AS TIMESTAMP_NTZ) as tag_timestamp 
from source_tags