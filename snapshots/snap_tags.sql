{% snapshot snap_tags %}

{{
    config(
      target_schema='snapshots',
      unique_key=['userid', 'movieid', 'tag'],
      strategy='timestamp',
      updated_at='tag_timestamp'
    )
}}

select
    userid,
    movieid,
    tag,
    tag_timestamp
from {{ ref('stg_tags') }}

{% endsnapshot %}