with source_ratings as (
    select * from {{ source('raw', 'ratings') }}
)
select userId ,
movieId	,
rating ,
CAST(timestamp AS TIMESTAMP_NTZ) as timestamp 
from source_ratings