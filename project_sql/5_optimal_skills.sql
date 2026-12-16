/* 
Question: What are the most optimal skills to learn?
    a. optimal: High Demand & High Paying

Deliverables:
- Identify skills that are high in demand and high paying for data analysts
- Focus on all job postings (can query remote too)
- Why? Targets skills that offer jon security (high demand) and 
financial security (high paying), offering insights for career development
*/


WITH skills_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM 
        job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = 'True'
    GROUP BY 
        skills_dim.skill_id
), -- when combining multiple CTEs, you must use a comma to separate them, instead of another WITH
average_salary AS (
    SELECT 
        skills_dim.skill_id,
        skills,
        ROUND(AVG(salary_year_avg), 2) AS avg_salary
        --round allows you to choose what collumn is 
        --rounded to how many decimal places
    FROM 
        job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE 
        job_title_short = 'Data Analyst'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = 'True'
    GROUP BY 
        skills_dim.skill_id
)

-- for best practices, combine the two CTEs using a primary or foreign key
-- skills.id

SELECT
    skills_demand.skill_id,
    skills_demand.skills,
    skills_demand.demand_count,
    average_salary.avg_salary
FROM skills_demand
INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
WHERE
    skills_demand.demand_count > 10
ORDER BY 
    avg_salary DESC,
    demand_count DESC
LIMIT 25;


--rewriting query concisely

SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary
FROM
    job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = 'True'
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
    -- You can't put aggregation functions in the WHERE clause,
    --so you must use HAVING instead
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;













