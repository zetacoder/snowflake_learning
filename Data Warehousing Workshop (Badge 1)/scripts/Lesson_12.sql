// Create an Ingestion Table for the NESTED JSON Data
create
or replace table library_card_catalog.public.nested_ingest_json (raw_nested_book VARIANT);
copy into library_card_catalog.public.nested_ingest_json
from
    @util_db.public.my_internal_stage files = ('json_book_author_nested.txt') file_format = (
        format_name = library_card_catalog.public.json_file_format
    );
-----------------
    //a few simple queries
select
    raw_nested_book
from
    nested_ingest_json;
select
    raw_nested_book:year_published
from
    nested_ingest_json;
select
    raw_nested_book:authors
from
    nested_ingest_json;
----------------
    //Use these example flatten commands to explore flattening the nested book and author data
select
    value:first_name
from
    nested_ingest_json,
    lateral flatten(input => raw_nested_book:authors);
select
    value:first_name
from
    nested_ingest_json,
    table(flatten(raw_nested_book:authors));
//Add a CAST command to the fields returned
SELECT
    value:first_name::varchar,
    value:last_name::varchar
from
    nested_ingest_json,
    lateral flatten(input => raw_nested_book:authors);
//Assign new column  names to the columns using "AS"
select
    value:first_name::varchar as first_nm,
    value:last_name::varchar as last_nm
from
    nested_ingest_json,
    lateral flatten(input => raw_nested_book:authors);
------------------
    create
    or replace table social_media_floodgates.public.TWEET_INGEST (RAW_STATUS VARIANT);
-----------------
    copy into social_media_floodgates.public.TWEET_INGEST
from
    @util_db.public.my_internal_stage files = ('nutrition_tweets.json') file_format = (
        format_name = library_card_catalog.public.json_file_format
    );
------------------
    //simple select statements -- are you seeing 9 rows?
select
    raw_status
from
    tweet_ingest;
select
    raw_status:entities
from
    tweet_ingest;
select
    raw_status:entities:hashtags
from
    tweet_ingest;
//Explore looking at specific hashtags by adding bracketed numbers
    //This query returns just the first hashtag in each tweet
select
    raw_status:entities:hashtags [0].text
from
    tweet_ingest;
//This version adds a WHERE clause to get rid of any tweet that
    //doesn't include any hashtags
select
    raw_status:entities:hashtags [0].text
from
    tweet_ingest
where
    raw_status:entities:hashtags [0].text is not null;
//Perform a simple CAST on the created_at key
    //Add an ORDER BY clause to sort by the tweet's creation date
select
    raw_status:created_at::date,
    COUNT(1)
from
    tweet_ingest
GROUP BY
    raw_status:created_at::date
order by
    raw_status:created_at::date;
---------------
select
    value
from
    tweet_ingest,
    lateral flatten (input => raw_status:entities:urls)
EXCEPT
select
    value
from
    tweet_ingest,
    table(flatten(raw_status:entities:urls));
--------------------
    //Flatten and return just the hashtag text, CAST the text as VARCHAR
select
    value:text::varchar as hashtag_used
from
    tweet_ingest,
    lateral flatten (input => raw_status:entities:hashtags);
//Add the Tweet ID and User ID to the returned table so we could join the hashtag back to it's source tweet
select
    raw_status:user:name::text as user_name,
    raw_status:id as tweet_id,
    value:text::varchar as hashtag_used
from
    tweet_ingest,
    lateral flatten (input => raw_status:entities:hashtags);
select
    *
from
    SOCIAL_MEDIA_FLOODGATES.INFORMATION_SCHEMA.TABLES
where
    table_name = 'TWEET_INGEST' --------------
    create
    or replace view social_media_floodgates.public.urls_normalized as (
        select
            raw_status:user:name::text as user_name,
            raw_status:id as tweet_id,
            value:display_url::text as url_used
        from
            tweet_ingest,
            lateral flatten (input => raw_status:entities:urls)
    );
----------------------
select
    *
from
    tweet_ingest create
    or replace view social_media_floodgates.public.HASHTAGS_NORMALIZED as (
        select
            raw_status:user:name::text as user_name,
            raw_status:id as tweet_id,
            value:text::text as url_used
        from
            tweet_ingest,
            lateral flatten (input => raw_status:entities:hashtags)
    );
    ------------------
select
    count(*)
from
    SOCIAL_MEDIA_FLOODGATES.INFORMATION_SCHEMA.VIEWS
where
    table_name = 'HASHTAGS_NORMALIZED'