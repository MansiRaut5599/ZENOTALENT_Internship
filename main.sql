-- Projects table
CREATE TABLE Projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(10, 2)
);

INSERT INTO Projects (proj_id, proj_name, start_date, end_date, budget) VALUES
(1, 'Website Redesign', '2023-01-15', '2023-06-30', 50000.00),
(2, 'Mobile App Development', '2023-03-01', '2024-02-28', 120000.50),
(3, 'Database Migration', '2023-07-01', '2023-09-15', 35000.75),
(4, 'Cloud Infrastructure Setup', '2023-09-01', '2024-01-31', 80000.00),
(5, 'E-commerce Platform Launch', '2023-10-01', '2024-06-30', 150000.00),
(6, 'Data Analytics Dashboard', '2024-01-10', '2024-05-20', 65000.25),
(7, 'AI Chatbot Integration', '2024-02-01', '2024-08-31', 95000.00),
(8, 'Network Security Upgrade', '2024-03-15', '2024-07-30', 48000.00),
(9, 'CRM System Customization', '2024-04-01', '2024-11-30', 110000.00),
(10, 'Internal Tool Development', '2024-05-01', '2024-10-31', 72000.50);


-- Teams Table
CREATE TABLE Teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    team_lead_id INT
);

INSERT INTO Teams (team_id, team_name, team_lead_id) VALUES
(1, 'Beta Force',101),
(2, 'Alpha Squad',102),
(3, 'DevOps Team', 103),
(4, 'Delta Team', 104),
(5, 'Echo Unit', 105),
(6, 'Fusion Crew', 106),
(7, 'AI/ML Team', 107);



-- Tasks table
CREATE TABLE Tasks (
    task_id INT PRIMARY KEY,
    proj_id INT,
    under_of INT,
    t_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    due_date DATE,
    FOREIGN KEY (proj_id) REFERENCES Projects(proj_id)
);

INSERT INTO Tasks (task_id, proj_id, under_of, t_name, status, due_date) VALUES
(1, 1, 201, 'Design Homepage', 'Completed', '2024-02-10'),
(2, 1, 202, 'Implement Contact Form', 'Completed', '2024-02-20'),
(3, 1, 203, 'Optimize Images', 'Pending', '2024-03-15'),
(4, 2, 204, 'Develop Login Feature', 'Completed', '2024-04-05'),
(5, 2, 205, 'Integrate Payment Gateway', 'Pending', '2024-05-10'),
(6, 2, 201, 'Write Unit Tests', 'Pending', '2024-06-01'),
(7, 3, 206, 'Extract Data from Old System', 'Completed', '2024-03-01'),
(8, 3, 207, 'Transform Data', 'Completed', '2024-03-20'),
(9, 3, 208, 'Load Data into New System', 'Pending', '2024-04-10'),
(10, 4, 209, 'Train Initial Model', 'Completed', '2024-05-20'),
(11, 4, 210, 'Fine-tune Model', 'Pending', '2024-06-15'),
(12, 4, 211, 'Deploy Model', 'Pending', '2024-07-10'),
(13, 5, 212, 'Update Dependencies', 'Completed', '2024-02-15'),
(14, 5, 213, 'Refactor Core Module', 'Pending', '2024-03-25'),
(15, 1, 201, 'SEO Optimization', 'Pending', '2024-04-05');


-- Model_Training table
CREATE TABLE Model_Training (
    training_id INT PRIMARY KEY,
    proj_id INT,
    mod_name VARCHAR(255),
    accuracy DECIMAL(5, 4),
    date_of_training DATE,
    FOREIGN KEY (proj_id) REFERENCES Projects(proj_id)
);

INSERT INTO Model_Training (training_id, proj_id, mod_name, accuracy, date_of_training) VALUES
(1, 4, 'GPT-3.5-finetuned', 0.9250, '2024-06-01'),
(2, 7, 'BERT-sentiment', 0.8875, '2024-05-10'),
(3, 4, 'ResNet-50-image', 0.9510, '2024-06-15'),
(4, 7, 'XLNet-QA', 0.9020, '2024-05-25'),
(5, 4, 'EfficientNet-B7', 0.9380, '2024-07-01');


-- Data_Sets table
CREATE TABLE Data_Sets (
    dataset_id INT PRIMARY KEY,
    proj_id INT,
    dataset_name VARCHAR(255),
    size_gb DECIMAL(10, 2),
    last_updated DATE,
    FOREIGN KEY (proj_id) REFERENCES Projects(proj_id)
);

INSERT INTO Data_Sets (dataset_id, proj_id, dataset_name, size_gb, last_updated) VALUES
(1, 4, 'Customer_Data_V1', 5.20, '2024-07-20'),
(2, 4, 'Mobile_Usage_Logs', 12.50, '2024-07-28'),
(3, 2, 'Legacy_DB_Backup', 8.10, '2024-06-15'),
(4, 3, 'Image_Recognition_Set', 25.00, '2024-07-05'),
(5, 1, 'Website Analytics', 5.20, '2024-04-15'),
(6, 6, 'Sales_Analytics_Raw', 15.30, '2024-07-18'),
(7, 7, 'Chatbot_Training_Corpus', 7.80, '2024-06-30'),
(8, 8, 'Network_Traffic_Logs', 18.90, '2024-07-29'),
(9, 9, 'CRM_Audit_Trails', 9.40, '2024-07-10'),
(10, 10, 'Internal_Docs_Archive', 6.00, '2024-07-22');

-- 1.
SELECT '--- Query 1 ---';
WITH ProjectTaskSummary AS (
    SELECT
        proj_id,
        COUNT(task_id) AS total_tasks,
        SUM(CASE WHEN t_name = 'Completed' THEN 1 ELSE 0 END) AS completed_tasks
    FROM
        Tasks
    GROUP BY
        proj_id
)
SELECT
    p.proj_name,
    pts.total_tasks,
    pts.completed_tasks
FROM
    Projects AS p
JOIN
    ProjectTaskSummary AS pts
    ON p.proj_id = pts.proj_id;
	
-- 2.using ROW_NUMBER()
SELECT '--- Query 2 ---';
WITH MemberTaskCount AS (
    SELECT
        under_of,
        COUNT(*) AS task_count
    FROM Tasks
    GROUP BY under_of
),
RankedMembers AS (
    SELECT
        under_of,
        task_count,
        ROW_NUMBER() OVER (ORDER BY task_count DESC) AS rn
    FROM MemberTaskCount
)
SELECT under_of, task_count
FROM RankedMembers
WHERE rn <= 2;


-- 3.avg due_date
SELECT '--- Query 3 ---';
SELECT t1.task_id, t1.t_name, t1.due_date, t1.proj_id
FROM Tasks t1
WHERE due_date < (
    SELECT TO_TIMESTAMP(AVG(EXTRACT(EPOCH FROM t2.due_date)))::DATE
    FROM Tasks t2
    WHERE t1.proj_id = t2.proj_id
);


-- 4. Maximum budget
SELECT '--- Query 4 ---';
SELECT proj_id, proj_name, budget
FROM Projects
WHERE budget = (SELECT MAX(budget) FROM Projects);


-- 5. completed task in %
SELECT '--- Query 5 ---';
SELECT
    p.proj_id,
    p.proj_name,
    COUNT(t.task_id) AS total_tasks,
    COUNT(CASE WHEN t.status = 'Completed' THEN 1 END) AS completed_tasks,
    CASE
        WHEN COUNT(t.task_id) = 0 THEN 0
        ELSE (COUNT(CASE WHEN t.status = 'Completed' THEN 1 END) * 100.0) / COUNT(t.task_id)
    END AS completion_percentage
FROM Projects p
LEFT JOIN Tasks t ON p.proj_id = t.proj_id
GROUP BY p.proj_id, p.proj_name
ORDER BY p.proj_name;


-- 6.
SELECT '--- Query 6 ---';
SELECT
    task_id,
    under_of,
    t_name,
    COUNT(*) OVER (PARTITION BY under_of) AS tasks_assigned_count
FROM Tasks
ORDER BY under_of, task_id;


-- 7. not completed
SELECT '--- Query 7 ---';
SELECT t.task_id, t.t_name, t.under_of, t.due_date
FROM Tasks t
JOIN Teams tm ON t.under_of = tm.team_lead_id
WHERE t.status != 'Completed'
  AND t.due_date BETWEEN CURRENT_DATE AND DATE_ADD(CURRENT_DATE, INTERVAL '15' DAY);



-- 8. no task assigned
SELECT '--- Query 8 ---';
SELECT p.proj_id, p.proj_name
FROM Projects p
LEFT JOIN Tasks t ON p.proj_id = t.proj_id
WHERE t.proj_id IS NULL;


-- 9. best accuracy
SELECT '--- Query 9 ---';
WITH RankedModels AS (
    SELECT
        mt.proj_id,
        mt.mod_name,
        mt.accuracy,
        ROW_NUMBER() OVER (PARTITION BY mt.proj_id ORDER BY mt.accuracy DESC) AS rn
    FROM Model_Training mt
)
SELECT
    p.proj_name,
    rm.mod_name,
    rm.accuracy
FROM Projects p
JOIN RankedModels rm ON p.proj_id = rm.proj_id
WHERE rm.rn = 1;


-- 10. larger than 10GB dataset
SELECT '--- Query 10 ---';
SELECT DISTINCT
    p.proj_id,
    p.proj_name
FROM Projects p
JOIN Data_Sets ds ON p.proj_id = ds.proj_id
WHERE ds.size_gb > 10
  AND ds.last_updated >= CURRENT_DATE - INTERVAL '15 days';
