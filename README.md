<div dir="rtl">

# مقدمه

📊 در این پروژه بازار کار داده را بررسی کرده‌ام. با تمرکز بر شغل تحلیلگر داده، به سراغ 💰 پردرآمدترین موقعیت‌ها، 🔥 پرتقاضاترین مهارت‌ها و 📈 نقطه‌ای رفته‌ام که تقاضای بالا و حقوق بالا به هم می‌رسند.

🔍 کوئری‌های SQL در [پوشه project_sql](/project_sql/) قرار دارند.

# انگیزه پروژه

من این پروژه را انجام دادم تا SQL را روی داده واقعی تمرین کنم و بفهمم برای ورود به تحلیل داده، یادگیری کدام مهارت‌ها ارزش بیشتری دارد.

داده‌ها از [دوره SQL لوک باروس](https://lukebarousse.com/sql) گرفته شده‌اند و شامل عنوان شغلی، حقوق، مکان و مهارت‌های موردنیاز آگهی‌های سال ۲۰۲۳ هستند.

### پرسش‌هایی که می‌خواستم پاسخ دهم

1. پردرآمدترین شغل‌های تحلیلگر داده کدام‌اند؟
2. این شغل‌ها چه مهارت‌هایی لازم دارند؟
3. پرتقاضاترین مهارت‌ها برای تحلیلگران داده کدام‌اند؟
4. کدام مهارت‌ها با حقوق بالاتر همراه‌اند؟
5. بهینه‌ترین مهارت‌ها برای یادگیری کدام‌اند؟

# ابزارهای استفاده‌شده

- **SQL:** ابزار اصلی تحلیل و استخراج نتایج از پایگاه داده.
- **PostgreSQL:** سیستم مدیریت پایگاه داده برای نگهداری داده آگهی‌ها.
- **Visual Studio Code:** محیط مدیریت پایگاه داده و اجرای کوئری‌ها.
- **Git و GitHub:** کنترل نسخه و اشتراک‌گذاری کوئری‌ها و تحلیل‌ها.

# تحلیل

### 1. پردرآمدترین شغل‌های تحلیلگر داده

موقعیت‌های دورکاری دارای حقوق مشخص را بر اساس میانگین حقوق سالانه مرتب کردم.

<div dir="ltr">

```sql
SELECT	
	job_id,
	job_title,
	job_location,
	job_schedule_type,
	salary_year_avg,
	job_posted_date,
    name AS company_name
FROM
    job_postings_fact
LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE
    job_title_short = 'Data Analyst' AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;
```

</div>

- **دامنه گسترده حقوق:** ۱۰ موقعیت برتر بین ۱۸۴٬۰۰۰ تا ۶۵۰٬۰۰۰ دلار قرار دارند. عدد ۶۵۰٬۰۰۰ فاصله زیادی با بقیه دارد.
- **تنوع کارفرمایان:** شرکت‌هایی مانند SmartAsset، Meta و AT&T در این فهرست‌اند.
- **تنوع عنوان شغلی:** از Data Analyst تا Director of Analytics.

![پردرآمدترین شغل‌ها](assets/1_top_paying_roles.png)

*حقوق ۱۰ شغل برتر تحلیلگر داده؛ نمودار با ChatGPT از نتایج کوئری ساخته شده است.*

### 2. مهارت‌های شغل‌های پردرآمد

نتایج کوئری اول را به جدول‌های مهارت پیوند دادم.

<div dir="ltr">

```sql
WITH top_paying_jobs AS (
    SELECT	
        job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM
        job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE
        job_title_short = 'Data Analyst' AND 
        job_location = 'Anywhere' AND 
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)

SELECT 
    top_paying_jobs.*,
    skills
FROM top_paying_jobs
INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY
    salary_year_avg DESC;
```

</div>

- **SQL** با ۸ مورد در صدر است.
- **Python** با ۷ مورد در رتبه بعد قرار دارد.
- **Tableau** با ۶ مورد نیز پرتقاضاست.
- مهارت‌هایی مانند **R**، **Snowflake**، **Pandas** و **Excel** هم تکرار شده‌اند.

از ۱۰ شغل برتر، ۸ شغل مهارت ثبت‌شده دارند و این شمارش مربوط به همان‌هاست.

![مهارت‌های شغل‌های پردرآمد](assets/2_top_paying_roles_skills.png)

*تعداد تکرار مهارت‌ها در پردرآمدترین شغل‌ها؛ نمودار با ChatGPT از نتایج کوئری ساخته شده است.*

### 3. پرتقاضاترین مهارت‌ها

مهارت‌هایی را شمردم که بیشتر از همه در آگهی‌های دورکاری تحلیلگر داده آمده‌اند.

<div dir="ltr">

```sql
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
```

</div>

- **SQL** و **Excel** همچنان پایه‌ای‌ترین مهارت‌ها هستند.
- **Python**، **Tableau** و **Power BI** اهمیت برنامه‌نویسی و مصورسازی داده را نشان می‌دهند.

| مهارت | تعداد آگهی |
|----------|--------------|
| SQL      | 7291         |
| Excel    | 4611         |
| Python   | 4330         |
| Tableau  | 3745         |
| Power BI | 2609         |

*۵ مهارت پرتقاضا*

### 4. مهارت‌ها بر اساس حقوق

میانگین حقوق مرتبط با هر مهارت را در موقعیت‌های دورکاری محاسبه کردم.

<div dir="ltr">

```sql
SELECT 
    skills,
    ROUND(AVG(salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True 
GROUP BY
    skills
ORDER BY
    avg_salary DESC
LIMIT 25;
```

</div>

- **کلان‌داده و یادگیری ماشین:** مهارت‌هایی مانند PySpark، Couchbase، DataRobot، Jupyter، Pandas و NumPy با حقوق‌های بالا همراه‌اند.
- **توسعه و استقرار:** GitLab، Kubernetes و Airflow ارزش هم‌پوشانی تحلیل داده و مهندسی را نشان می‌دهند.
- **رایانش ابری:** Elasticsearch، Databricks و GCP اهمیت محیط‌های ابری را نشان می‌دهند.

| مهارت | میانگین حقوق (دلار) |
|---------------|-------------------:|
| pyspark       |            208,172 |
| bitbucket     |            189,155 |
| couchbase     |            160,515 |
| watson        |            160,515 |
| datarobot     |            155,486 |
| gitlab        |            154,500 |
| swift         |            153,750 |
| jupyter       |            152,777 |
| pandas        |            151,821 |
| elasticsearch |            145,000 |

*۱۰ مهارت با بالاترین میانگین حقوق*

### 5. بهینه‌ترین مهارت‌ها برای یادگیری

مهارت‌هایی با بیش از ۱۰ آگهی را بر اساس میانگین حقوق مرتب کردم.

<div dir="ltr">

```sql
SELECT 
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg), 0) AS avg_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = True 
GROUP BY
    skills_dim.skill_id
HAVING
    COUNT(skills_job_dim.job_id) > 10
ORDER BY
    avg_salary DESC,
    demand_count DESC
LIMIT 25;
```

</div>

| شناسه | مهارت | تعداد آگهی | میانگین حقوق (دلار) |
|----------|------------|--------------|-------------------:|
| 8        | go         | 27           |            115,320 |
| 234      | confluence | 11           |            114,210 |
| 97       | hadoop     | 22           |            113,193 |
| 80       | snowflake  | 37           |            112,948 |
| 74       | azure      | 34           |            111,225 |
| 77       | bigquery   | 13           |            109,654 |
| 76       | aws        | 32           |            108,317 |
| 4        | java       | 17           |            106,906 |
| 194      | ssis       | 12           |            106,683 |
| 233      | jira       | 20           |            104,918 |

*۱۰ مهارت اول به ترتیب حقوق*

- **زبان‌های برنامه‌نویسی:** Python با ۲۳۶ و R با ۱۴۸ آگهی پرتقاضا هستند، با میانگین حدود ۱۰۱٬۳۹۷ و ۱۰۰٬۴۹۹ دلار.
- **فناوری‌های ابری:** Snowflake، Azure، AWS و BigQuery تقاضای قابل‌توجه و حقوق نسبتاً بالایی دارند.
- **هوش تجاری و مصورسازی:** Tableau با ۲۳۰ آگهی و حدود ۹۹٬۲۸۸ دلار، و Looker با ۴۹ آگهی و حدود ۱۰۳٬۷۹۵ دلار.
- **پایگاه داده:** Oracle، SQL Server و NoSQL میانگین حقوقی بین ۹۷٬۷۸۶ تا ۱۰۴٬۵۳۴ دلار دارند.

# آنچه یاد گرفتم

- **🧩 کوئری‌های پیچیده:** پیوند چند جدول و استفاده از عبارت WITH برای ساخت نتایج میانی.
- **📊 تجمیع داده:** خلاصه‌سازی داده با GROUP BY، HAVING و توابعی مانند COUNT و AVG.
- **💡 حل مسئله:** تبدیل پرسش‌های واقعی به کوئری‌هایی با نتیجه قابل استفاده.

# نتیجه‌گیری

1. **حقوق:** شغل‌های دورکاری تحلیلگر داده دامنه حقوقی گسترده‌ای دارند و بیشترین مقدار ۶۵۰٬۰۰۰ دلار است.
2. **شغل‌های پردرآمد:** SQL پرتکرارترین مهارت در میان آن‌هاست.
3. **تقاضا:** SQL پرتقاضاترین مهارت است و یادگیری آن برای کارجویان ضروری است.
4. **مهارت‌های تخصصی:** مهارت‌هایی مانند PySpark و Bitbucket بالاترین میانگین حقوق را دارند.
5. **انتخاب مسیر یادگیری:** SQL پایه کار است و Python و Tableau تقاضای بالا را با حقوق مناسب ترکیب می‌کنند.

### سخن پایانی

به‌عنوان دانشجوی فیزیک، این پروژه برایم تمرینی بود در پرسیدن سؤال مشخص از داده و سنجیدن پاسخ با عدد. نتایج آن به من کمک می‌کند اولویت‌های یادگیری‌ام را در تحلیل داده مشخص کنم.

📫 [GitHub](https://github.com/shayan2030)

</div>
