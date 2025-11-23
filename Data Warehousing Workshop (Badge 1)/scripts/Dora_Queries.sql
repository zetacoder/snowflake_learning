--DWW01
use database UTIL_DB;
use schema PUBLIC;
use role ACCOUNTADMIN;
--Do NOT EDIT ANYTHING BELOW THIS LINE
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW01' as step,(
                select
                    count(*)
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.SCHEMATA
                where
                    schema_name in ('FLOWERS', 'VEGGIES', 'FRUITS')
            ) as actual,
            3 as expected,
            'Created 3 Garden Plant schemas' as description
    );
    --DWW02
    --Do NOT EDIT ANYTHING BELOW THIS LINE
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW02' as step,(
                select
                    count(*)
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.SCHEMATA
                where
                    schema_name = 'PUBLIC'
            ) as actual,
            0 as expected,
            'Deleted PUBLIC schema.' as description
    );
    --DWW03
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW03' as step,(
                select
                    count(*)
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'ROOT_DEPTH'
            ) as actual,
            1 as expected,
            'ROOT_DEPTH Table Exists' as description
    );
    --DWW04
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW04' as step,(
                select
                    count(*) as SCHEMAS_FOUND
                from
                    UTIL_DB.INFORMATION_SCHEMA.SCHEMATA
            ) as actual,
            2 as expected,
            'UTIL_DB Schemas' as description
    );
    --DWW05
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW05' as step,(
                select
                    row_count
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'ROOT_DEPTH'
            ) as actual,
            3 as expected,
            'ROOT_DEPTH row count' as description
    );
    --DWW06
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW06' as step,(
                select
                    count(*)
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'VEGETABLE_DETAILS'
            ) as actual,
            1 as expected,
            'VEGETABLE_DETAILS Table' as description
    );
    ---------------------
    --DELETE
    --
SELECT
    PLANT_NAME,
    COUNT(1) CT
FROM
    GARDEN_PLANTS.VEGGIES.VEGETABLE_DETAILS
GROUP BY
    PLANT_NAME
HAVING
    COUNT(1) > 1
WHERE
    PLANT_NAME = 'Spinach'
    AND ROOT_DEPTH_CODE = 'D';
    ---------------------
    --DWW07
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW07' as step,(
                select
                    row_count
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'VEGETABLE_DETAILS'
            ) as actual,
            41 as expected,
            'VEG_DETAILS row count' as description
    );
    -------------
    --DWW08
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW08' as step,(
                select
                    iff(count(*) = 0, 0, count(*) / count(*))
                from
                    table(information_schema.query_history())
                where
                    query_text like 'execute NOTEBOOK%Uncle Yer%'
            ) as actual,
            1 as expected,
            'Notebook success!' as description
    );
SELECT
    *
FROM
    GARDEN_PLANTS.FRUITS.FRUIT_DETAILS -------------
    --DWW09
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW09' as step,(
                select
                    iff(count(*) = 0, 0, count(*) / count(*))
                from
                    snowflake.account_usage.query_history
                where
                    query_text like 'execute streamlit "GARDEN_PLANTS"."FRUITS".%'
            ) as actual,
            1 as expected,
            'SiS App Works' as description
    );
    ------------------
    --DWW10
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW10' as step,(
                select
                    count(*)
                from
                    UTIL_DB.INFORMATION_SCHEMA.stages
                where
                    stage_name = 'MY_INTERNAL_STAGE'
                    and stage_type is null
            ) as actual,
            1 as expected,
            'Internal stage created' as description
    );
    ------------------------
    --DWW11
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW11' as step,(
                select
                    row_count
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'VEGETABLE_DETAILS_SOIL_TYPE'
            ) as actual,
            42 as expected,
            'Veg Det Soil Type Count' as description
    );
    ---------------------
    --DWW12
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW12' as step,(
                select
                    row_count
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'VEGETABLE_DETAILS_PLANT_HEIGHT'
            ) as actual,
            41 as expected,
            'Veg Detail Plant Height Count' as description
    );
    -----------------------------------
    --DWW13
    --Set your worksheet drop list role to ACCOUNTADMIN
    --Set your worksheet drop list database and schema to the location of your GRADER function
    -- DO NOT EDIT ANYTHING BELOW THIS LINE. THE CODE MUST BE RUN EXACTLY AS IT IS WRITTEN
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW13' as step,(
                select
                    row_count
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'LU_SOIL_TYPE'
            ) as actual,
            8 as expected,
            'Soil Type Look Up Table' as description
    );
    ------------------------------------
    --DWW14
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW14' as step,(
                select
                    count(*)
                from
                    GARDEN_PLANTS.INFORMATION_SCHEMA.FILE_FORMATS
                where
                    FILE_FORMAT_NAME = 'L9_CHALLENGE_FF'
                    and FIELD_DELIMITER = '\t'
            ) as actual,
            1 as expected,
            'Challenge File Format Created' as description
    );
    -------------------------------
    --DWW15
    -- Set your worksheet drop lists
    -- DO NOT EDIT THE CODE
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW15' as step,(
                select
                    count(*)
                from
                    LIBRARY_CARD_CATALOG.PUBLIC.Book_to_Author ba
                    join LIBRARY_CARD_CATALOG.PUBLIC.author a on ba.author_uid = a.author_uid
                    join LIBRARY_CARD_CATALOG.PUBLIC.book b on b.book_uid = ba.book_uid
            ) as actual,
            6 as expected,
            '3NF DB was Created.' as description
    );
    -------------------
    --DWW16
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW16' as step,(
                select
                    row_count
                from
                    LIBRARY_CARD_CATALOG.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'AUTHOR_INGEST_JSON'
            ) as actual,
            6 as expected,
            'Check number of rows' as description
    );
    ------------------------
    --DWW17
    -- Set your worksheet drop lists. DO NOT EDIT THE DORA CODE.
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW17' as step,(
                select
                    row_count
                from
                    LIBRARY_CARD_CATALOG.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'NESTED_INGEST_JSON'
            ) as actual,
            5 as expected,
            'Check number of rows' as description
    );
    ---------------
    --DWW18
    -- Set your worksheet drop lists. DO NOT EDIT THE DORA CODE.
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW18' as step,(
                select
                    row_count
                from
                    SOCIAL_MEDIA_FLOODGATES.INFORMATION_SCHEMA.TABLES
                where
                    table_name = 'TWEET_INGEST'
            ) as actual,
            9 as expected,
            'Check number of rows' as description
    );
    -----------
    --DWW19
select
    GRADER(
        step,
        (actual = expected),
        actual,
        expected,
        description
    ) as graded_results
from
    (
        SELECT
            'DWW19' as step,(
                select
                    count(*)
                from
                    SOCIAL_MEDIA_FLOODGATES.INFORMATION_SCHEMA.VIEWS
                where
                    table_name = 'HASHTAGS_NORMALIZED'
            ) as actual,
            1 as expected,
            'Check number of rows' as description
    );