/* 
Question:  What are the top skills based on salary for my role?

Deliverables:
- Look at the aver4age salary associated with each skill for data
 analyst positions
- Focuses on roles with specified salaries 
- Why? Reveals how different skills impact salary lvl for data 
analysts and helps identify the most lucrative skills to develop
*/

SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 2) AS avg_salary
    --round allows you to choose what collumn is 
    --rounded to how many decimal places
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE 
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
GROUP BY 
    skills
ORDER BY 
    avg_salary DESC
LIMIT 10