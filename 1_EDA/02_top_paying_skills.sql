/*
Question: What are the highest paying skills for data engineers
- Calculate the median salary for each skill required in
- Focus on remote positions with specified salaries
- Include skill frequency to identify both salary and demand
- Why? Helps identify which skills command the highest
*/

SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home = True
    -- AND jpf.job_location = 'United States'
GROUP BY 
    sd.skills
HAVING demand_count > 200
ORDER BY 
    median_salary DESC
LIMIT 25;

/*
Key takeaways from remote:
• Highest Earner. rust leads the list with a median salary of $210,000, though it has a relatively niche demand count of 232.
• High-Pay, High-Demand Standout. terraform ties for second place at $184,000 (alongside golang) while maintaining a substantially higher demand count of 3,248—more than triple any other skill in the top 10.
• 10th Place Tie-Breaker. bitbucket and django are tied at $155,000 for the 10th spot; bitbucket is plotted above because it appears first in your sorted table and carries a higher demand count (478 vs. 265).
*/
┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_count │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ terraform  │      184000.0 │         3248 │
│ golang     │      184000.0 │          912 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ bitbucket  │      155000.0 │          478 │
│ django     │      155000.0 │          265 │
│ atlassian  │      151500.0 │          249 │
│ c          │      151500.0 │          444 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ css        │      150000.0 │          262 │
│ airflow    │      150000.0 │         9996 │
│ ruby       │      150000.0 │          736 │
│ redis      │      149000.0 │          605 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
│ kafka      │      145000.0 │         6415 │
│ git        │      140000.0 │         4641 │
│ pandas     │      140000.0 │         2929 │
│ word       │      140000.0 │          650 │
└────────────┴───────────────┴──────────────┘

/*
Key takeaways from US:
• Highest Earner & Demand Leader: mongo takes the top spot at $207,000 while also holding the highest demand count in the top 10 (2,097).
• Mid-Tier Ties: puppet and ansible tie for 5th place at $157,500, while zoom and typescript tie for 7th at $155,000.
• Seven-Way Tie at $150,000: Seven skills (node, ruby, redis, pytorch, kubernetes, cassandra, and kafka) share a median salary of $150,000. node and ruby are plotted in the 9th and 10th spots based on your table's current order, though kafka (14,688) and kubernetes (6,384) have much higher demand counts.

*/
┌───────────────┬───────────────┬──────────────┐
│    skills     │ median_salary │ demand_count │
│    varchar    │    double     │    int64     │
├───────────────┼───────────────┼──────────────┤
│ mongo         │      207000.0 │         2097 │
│ rust          │      175000.0 │          282 │
│ atlassian     │      165000.0 │          506 │
│ golang        │      158500.0 │          537 │
│ puppet        │      157500.0 │          260 │
│ ansible       │      157500.0 │         1169 │
│ zoom          │      155000.0 │          215 │
│ typescript    │      155000.0 │          565 │
│ node          │      150000.0 │          388 │
│ ruby          │      150000.0 │         1298 │
│ redis         │      150000.0 │          735 │
│ pytorch       │      150000.0 │          982 │
│ kubernetes    │      150000.0 │         6384 │
│ cassandra     │      150000.0 │         4296 │
│ kafka         │      150000.0 │        14688 │
│ airflow       │      147500.0 │        11337 │
│ graphql       │      146500.0 │          665 │
│ c             │      146325.0 │         1578 │
│ terraform     │      145000.0 │         4955 │
│ fastapi       │      145000.0 │          295 │
│ vmware        │      143798.0 │          241 │
│ slack         │      142500.0 │          203 │
│ splunk        │      142500.0 │         1181 │
│ elasticsearch │      141420.0 │         1649 │
│ scala         │      140500.0 │        14921 │
└───────────────┴───────────────┴──────────────┘