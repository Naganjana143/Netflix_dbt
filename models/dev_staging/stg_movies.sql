with source as (
    select * from {{ source('raw', 'movies') }}
),
base as (
    select
        movieid as movie_id,
        trim(regexp_replace(title, '\\s*\\(\\d{4}\\)$', '')) as title,
        try_to_number(regexp_substr(title, '\\((\\d{4})\\)', 1, 1, 'e', 1)) as release_year,
        split(genres,'|') as genres
    from source
)
select b.movie_id,
b.title,
b.release_year,
g.value::string as genre
from base as b,
lateral flatten(input => b.genres) as g