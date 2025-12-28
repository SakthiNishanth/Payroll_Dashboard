
-- Payroll Analytics SQL Script

-- ===============================
-- Table Creation
-- ===============================
CREATE TABLE payroll (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    gender VARCHAR(10),
    department VARCHAR(50),
    designation VARCHAR(50),
    join_date DATE,
    basic_salary DECIMAL(10,2),
    hra DECIMAL(10,2),
    allowances DECIMAL(10,2),
    gross_salary DECIMAL(10,2),
    overtime_hours INT,
    overtime_pay DECIMAL(10,2),
    bonus DECIMAL(10,2),
    total_earnings DECIMAL(10,2),
    pf_deduction DECIMAL(10,2),
    tax_deduction DECIMAL(10,2),
    other_deductions DECIMAL(10,2),
    total_deductions DECIMAL(10,2),
    net_salary DECIMAL(10,2),
    leave_days INT
);

-- ===============================
-- KPI Queries
-- ===============================

-- 1. Monthly Payroll Cost (Department-wise)
SELECT 
    department,
    SUM(net_salary) AS total_payroll_cost
FROM payroll
GROUP BY department;

-- 2. Average Salary
SELECT 
    department,
    AVG(net_salary) AS average_salary
FROM payroll
GROUP BY department;

-- 3. Overtime Trends
SELECT 
    department,
    SUM(overtime_hours) AS total_overtime_hours,
    SUM(overtime_pay) AS total_overtime_cost
FROM payroll
GROUP BY department;

-- 4. Leave Patterns
SELECT 
    department,
    AVG(leave_days) AS average_leave_days
FROM payroll
GROUP BY department;

-- ===============================
-- Additional Analysis
-- ===============================

-- Salary Distribution
SELECT 
    department,
    MIN(net_salary) AS min_salary,
    MAX(net_salary) AS max_salary,
    AVG(net_salary) AS avg_salary
FROM payroll
GROUP BY department;

-- Employees with High Overtime
SELECT 
    employee_id,
    employee_name,
    department,
    overtime_hours
FROM payroll
WHERE overtime_hours > 30
ORDER BY overtime_hours DESC;
