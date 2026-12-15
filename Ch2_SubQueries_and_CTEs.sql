/* SUBQUERIES*/
-- Things inside the parentheses are executed first, and then the outer query is executed.

-- query to find all job postings in January

SELECT *
FROM (-- Subquery starts here
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT (MONTH FROM job_posted_date) = 1
) AS subquery
WHERE job_title_short = 'Data Analyst';
-- Subquery ends here


SELECT 
    company_id,
    name AS company_name
FROM 
    company_dim
WHERE company_id IN (
    SELECT 
        company_id
    FROM 
        job_postings_fact
    WHERE 
        job_no_degree_mention = true 
)

/* CTEs (Common Table Expressions)*/
-- CTEs are temporary result sets that can be referenced within a SELECT, INSERT, UPDATE, or DELETE statement. They are defined using the WITH clause and can be used to simplify complex queries by breaking them down into smaller, more manageable parts.
-- these only exist during the execution of the query, and are not stored as an object in the database.

-- query to find all job postings in January

WITH january_jobs AS ( -- CTE starts here
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT (MONTH FROM job_posted_date) = 1
) -- CTE ends here
SELECT *
FROM january_jobs

select *
from company_dim
limit 5;


/*
Find the companies that have the most job openings.
- Get the total number of job postings per company id
- Return the total number of jobs with the company name
*/


WITH company_job_count AS (

    SELECT 
        company_id,
        COUNT(*) AS total_jobs
    FROM
        job_postings_fact
    GROUP BY
        company_id
)
/*--combining company_dim table with job_postings_fact with a left join
    -- This will return all the companies in the company_dim table, 
    even if they don't have any job postings in the job_postings_fact table. 
*/
SELECT 
    company_dim.name AS company_name,
    company_job_count.total_jobs
FROM company_dim
LEFT JOIN company_job_count ON company_job_count.company_id = company_dim.company_id
ORDER BY
    total_jobs DESC
-- now we have the company name and the total number of jobs for each company



/* PRACTICE PROBLEM 7
/* Find the count of the number of remote job postings per skill
    - Display the top 5 skills by their demand in remote jobs
    - Include skill ID, name, and count of postings requiring the skill
*/

-- this will require an inner join


WITH remote_job_skills AS (
    SELECT 
        skill_id,
        COUNT(*) AS skill_count
    FROM
        skills_job_dim AS skills_to_job
    INNER JOIN 
            job_postings_fact AS job_postings ON job_postings.job_id = skills_to_job.job_id
    WHERE 
        job_postings.job_work_from_home = true AND
        job_postings.job_title_short = 'Data Analyst'
    GROUP BY
        skill_id
)

SELECT 
    skills.skill_id,
    skills AS skill_name,
    skill_count
FROM remote_job_skills
INNER JOIN skills_dim AS skills ON skills.skill_id = remote_job_skills.skill_id
ORDER BY
    skill_count DESC
LIMIT 5;


/* UNION OPERATORS */
/* Combine result sets of two or more
SELECT statements into a single result set
- Union: Remove duplicate rows
- UNION ALL: Keep duplicate rows
- Each SELECT statement within the UNION must 
have the same number of columns in the result sets
with similar data types
*/


-- Get jobs and companies from Janurary
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs

UNION

-- Get jobs and companies from February
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs



-- Get jobs and companies from Janurary
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    january_jobs

UNION ALL

-- Get jobs and companies from February
SELECT
    job_title_short,
    company_id,
    job_location
FROM
    february_jobs

UNION ALL -- combines another table

SELECT
    job_title_short,
    company_id,
    job_location
FROM
   march_jobs


/* Practice Problem 8 */
/* Find job posting from the first 
quarter that have a salary greater than $70k
- Combine job posting table from the first quarter of 2023 (Jan-Mar)
- Get job postings with an average yearly salary > $70k
*/

SELECT 
job_title_short,
job_location,
job_posted_date::DATE,
salary_year_avg
FROM (
    
    SELECT *
    FROM january_jobs
    UNION ALL
    SELECT *
    FROM february_jobs
    UNION ALL
    SELECT *
    FROM march_jobs
) AS q1_job_postings
WHERE salary_year_avg > 70000 AND
job_title_short = 'Data Analyst'
ORDER BY 
   salary_year_avg DESC    




