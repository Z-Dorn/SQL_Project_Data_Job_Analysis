/*
Example of casting data types in PostgreSQL

SELECT
    '2023-02-19'::DATE,
    '123'::INTEGER,
    'true'::BOOLEAN,
    '3.14'::REAL;
*/

SELECT 
    job_title_short AS title,
    job_location AS location,
    job_posted_date  AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time,
    EXTRACT (MONTH FROM job_postings_fact) AS date_month,
        EXTRACT (YEAR FROM job_postings_fact) AS date_year

/* the ::DATE casts the job_posted_date column to a date data type from a 
    timestamp data type
 the AT TIME ZONE 'UTC' AT TIME ZONE 'EST' converts the timestamp to 
 Eastern Standard Time (EST)
 EXTRACT - gets fields from date/time values (year, month, day, etc.)
  */
FROM
    job_postings_fact




/* How job postings are trending from month to month */

SELECT
    COUNT(job_id) AS job_posted_count,
    EXTRACT (MONTH FROM job_posted_date) AS month
FROM
    job_postings_fact
WHERE job_title_short = 'Data Analyst'
Group BY
    month
ORDER BY
    job_posted_count DESC;

/* PRACTICE PROBLEM 6 */

CREATE TABLE january_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT (MONTH FROM job_posted_date) = 1;

CREATE TABLE february_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT (MONTH FROM job_posted_date) = 2;

CREATE TABLE march_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT (MONTH FROM job_posted_date) = 3;


/* CASE EXPRESSION 
-- Used to apply conditional logic to SQL queries. It allows you to evaluate a series of conditions and return a specific value based on the first condition that is met.

Label new column as follows
- Anywhere = Remote
- New York, NY = New York
- Washington, DC = DC
- Miami, FL = local
- All other locations = Onsite
*/

SELECT
    job_title_short,
    job_location,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'New York, NY' THEN 'New York'
        WHEN job_location = 'Washington, DC' THEN 'Local'
        WHEN job_location = 'Miami,FL' THEN 'MIA'
        ELSE 'Onsite'
    END AS location_category
FROM job_postings_fact
limit 10;

select * 
from job_postings_fact
limit 4;

-- How many jobs I have availabel to me (Local, Remote, Onsite) based on the CASE expression above

SELECT
    COUNT(job_id) AS job_posted_count,
    CASE
        WHEN job_location = 'Anywhere' THEN 'Remote'
        WHEN job_location = 'Washington, DC' THEN 'Local'
        ELSE 'Onsite'
    END AS location_category
FROM job_postings_fact
WHERE job_title_short = 'Data Analyst'
GROUP BY
    location_category;

/* Results:
Before adding WHERE -- Onsite = 713293
                        Remote = 69606
                        Local = 4787
After adding WHERE -- Onsite = 181660
                        Remote = 13331
                        Local = 1602
*/


