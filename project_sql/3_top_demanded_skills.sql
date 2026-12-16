/*
 Question: What are the most in-demand skills for my role?

Deliverables:
 - Join Job postings to inner join table similar to query 2
 - Identify the top 5 most in-demand skills for data analysts
 - Focus on all job postings (not just remote)
 - Why? Retrieves top 5 skills with the highest demand, providing 
 insights into most valuable skills for job seekers to develop
 */


SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Data Analyst'
GROUP BY 
    skills
ORDER BY 
    demand_count DESC
LIMIT 5

