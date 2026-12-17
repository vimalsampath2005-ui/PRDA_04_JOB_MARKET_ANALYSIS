use project_job_market_analysis;
select*from Market;
select*from project_job_market_analysis.Market
limit 10;
select count(*) as total_jobs
from project_job_market_analysis.Market;
SELECT 
    Location,
    COUNT(*) AS Total_Jobs
FROM project_job_market_analysis.Market
GROUP BY Location
ORDER BY Total_Jobs DESC
LIMIT 10;
describe Market;
SELECT Salary_Estimate
FROM Market
LIMIT 10;
SELECT
    Salary_Estimate
FROM Market
WHERE Salary_Estimate IS NOT NULL
LIMIT 10;
SELECT
    Job_Title,
    Salary_Estimate,
    Location
FROM Market
LIMIT 20;
SELECT
    Salary_Estimate,
    Location
FROM Market
WHERE Salary_Estimate IS NOT NULL
LIMIT 20;
SELECT
    Industry,
    COUNT(*) AS Total_Jobs
FROM Market
GROUP BY Industry
ORDER BY Total_Jobs DESC
LIMIT 5;
SELECT
    Company_Name,
    COUNT(*) AS Total_Openings
FROM Market
GROUP BY Company_Name
ORDER BY Total_Openings DESC
LIMIT 10;
SELECT
    Job_Title,
    COUNT(*) AS Total_Jobs
FROM Market
GROUP BY Job_Title
ORDER BY Total_Jobs DESC
LIMIT 10;
SELECT
    Job_Title,
    AVG(
        CAST(
            REPLACE(
                REPLACE(Salary_Estimate, '$', ''),
                ',', ''
            ) AS DECIMAL(10,2)
        )
    ) AS Average_Salary
FROM Market
GROUP BY Job_Title
ORDER BY Average_Salary DESC
LIMIT 10;
SELECT
    Degree,
    AVG(
        (
            CAST(REGEXP_SUBSTR(Salary_Estimate, '[0-9]+') AS UNSIGNED)
            +
            CAST(REGEXP_SUBSTR(Salary_Estimate, '[0-9]+', 1, 2) AS UNSIGNED)
        ) / 2 * 1000
    ) AS Average_Salary
FROM Market
WHERE Degree IS NOT NULL
AND Salary_Estimate REGEXP '[0-9]+K.*-[0-9]+K'
GROUP BY Degree
ORDER BY Average_Salary DESC;
SELECT
    Industry,
    COUNT(*) AS Total_Jobs
FROM Market
WHERE Job_Title LIKE '%Data Scientist%'
   OR Job_Title LIKE '%Data Science%'
   OR Job_Title LIKE '%Machine Learning%'
GROUP BY Industry
ORDER BY Total_Jobs DESC
LIMIT 5;
SELECT
    Company_Name,
    COUNT(*) AS Total_Openings
FROM Market
WHERE Company_Name IS NOT NULL
GROUP BY Company_Name
ORDER BY Total_Openings DESC
LIMIT 10;
SELECT
    Job_Title,
    COUNT(*) AS Total_Jobs
FROM Market
WHERE Job_Title IS NOT NULL
GROUP BY Job_Title
ORDER BY Total_Jobs DESC
LIMIT 10;
SELECT
    Job_Title,
    COUNT(*) AS Total_Jobs,
    AVG(
        (
            CAST(REGEXP_SUBSTR(Salary_Estimate, '[0-9]+') AS UNSIGNED)
            +
            CAST(REGEXP_SUBSTR(Salary_Estimate, '[0-9]+', 1, 2) AS UNSIGNED)
        ) / 2 * 1000
    ) AS Average_Salary
FROM Market
WHERE Job_Title IS NOT NULL
AND Salary_Estimate REGEXP '[0-9]+K.*[0-9]+K'
GROUP BY Job_Title
ORDER BY Total_Jobs DESC
LIMIT 10;
SELECT
    Job_Title,
    SUM(`Python`) AS Python_Jobs,
    SUM(`Spark`) AS Spark_Jobs,
    SUM(`AWS`) AS AWS_Jobs,
    SUM(`Excel`) AS Excel_Jobs,
    SUM(`sql`) AS SQL_Jobs
FROM Market
GROUP BY Job_Title
ORDER BY Python_Jobs DESC;
SHOW COLUMNS FROM Market
WHERE Field LIKE '%Salary%'
   OR Field LIKE '%Degree%';
SELECT
    Degree,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary
FROM Market
GROUP BY Degree
ORDER BY Average_Salary DESC;
SELECT
    Job_Title,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary
FROM Market
GROUP BY Job_Title
ORDER BY Average_Salary DESC
LIMIT 10;
SELECT
    Location,
    COUNT(*) AS Total_Jobs,
    ROUND(AVG(Avg_SalaryK), 2) AS Average_Salary
FROM Market
GROUP BY Location
ORDER BY Average_Salary DESC
LIMIT 10;
SELECT
    Location,
    ROUND(AVG(NULLIF(Lower_Salary, -1)), 2) AS Average_Min_Salary,
    ROUND(AVG(NULLIF(Upper_Salary, -1)), 2) AS Average_Max_Salary
FROM Market
GROUP BY Location
ORDER BY Average_Min_Salary DESC;
SELECT
    Industry,
    COUNT(*) AS Total_Jobs
FROM Market
WHERE Industry IS NOT NULL
  AND Industry != '-1'
GROUP BY Industry
ORDER BY Total_Jobs DESC
LIMIT 5;
SELECT
    Company_Name,
    COUNT(*) AS Total_Jobs
FROM Market
WHERE Company_Name IS NOT NULL
  AND Company_Name != '-1'
GROUP BY Company_Name
ORDER BY Total_Jobs DESC
LIMIT 10;
SELECT
    Job_Title,
    COUNT(*) AS Total_Jobs
FROM Market
GROUP BY Job_Title
ORDER BY Total_Jobs DESC
LIMIT 10;
SELECT
    Job_Title,
    SUM(`excel`) AS Excel_Jobs,
    SUM(`sql`) AS SQL_Jobs,
    SUM(`sas`) AS SAS_Jobs,
    SUM(`keras`) AS Keras_Jobs,
    SUM(`pytorch`) AS Pytorch_Jobs,
    SUM(`hadoop`) AS Hadoop_Jobs,
    SUM(`tableau`) AS Tableau_Jobs
FROM Market
GROUP BY Job_Title
ORDER BY SQL_Jobs DESC;
SELECT
    COUNT(*) AS Total_Jobs,
    COUNT(DISTINCT Company_Name) AS Total_Companies,
    COUNT(DISTINCT Industry) AS Total_Industries,
    ROUND(AVG(Avg_SalaryK), 2) AS Overall_Average_Salary
FROM Market;
select*from project_job_market_analysis.Market;
