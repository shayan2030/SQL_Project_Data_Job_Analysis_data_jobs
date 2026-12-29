/*
پرسش: پرتقاضاترین مهارت‌ها برای تحلیلگران داده کدام‌اند؟
- پیوند جدول آگهی‌ها با جدول‌های مهارت (مشابه کوئری دوم)
- شناسایی ۵ مهارت پرتقاضا
- فقط آگهی‌های دورکاری
- هدف: شناخت ارزشمندترین مهارت‌ها برای کارجویان
*/

SELECT 
    skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT 5;

/*
تحلیل پرتقاضاترین مهارت‌ها در ۲۰۲۳:
SQL و Excel همچنان مهارت‌های پایه و اساسی هستند.
Python، Tableau و Power BI اهمیت روزافزون مهارت‌های فنی و مصورسازی داده را نشان می‌دهند.

[
  {
    "skills": "sql",
    "demand_count": "7291"
  },
  {
    "skills": "excel",
    "demand_count": "4611"
  },
  {
    "skills": "python",
    "demand_count": "4330"
  },
  {
    "skills": "tableau",
    "demand_count": "3745"
  },
  {
    "skills": "power bi",
    "demand_count": "2609"
  }
]
*/