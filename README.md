📊 Payroll Management & Analytics Dashboard

## 📝 Project Overview
This project is a comprehensive data analytics solution designed to manage and visualize organizational payroll data. By integrating **Excel**, **SQL**, and **Power BI**, the project transforms raw employee records into an interactive dashboard that provides HR professionals and financial analysts with actionable insights into workforce costs, salary distributions, and overtime trends.

The dashboard helps in identifying high-expenditure departments, monitoring overtime hours, and understanding the correlation between leave days and total payouts, ensuring a transparent and data-driven approach to payroll management.

---

## 🎯 Project Objectives
- To automate the payroll data processing workflow from raw files to visual reports.
- To analyze salary structures across different departments (IT, HR, Finance, Operations).
- To track and visualize Key Performance Indicators (KPIs) such as Total Payroll, Average Salary, and Total Overtime Pay.
- To identify patterns in employee leave and its financial implications on the organization.

---

## 🛠️ Tech Stack & Tools Used
- **Microsoft Excel:** Used for initial data collection, data entry, and basic cleaning (handling null values and formatting).
- **SQL (MySQL/PostgreSQL/SQL Server):** Used for structured data storage, complex querying, and aggregating data to prepare it for visualization.
- **Power BI:** The primary visualization tool used for creating interactive charts, slicers, and DAX-based calculated measures.
- **GitHub:** For version control and project documentation.

---

## 🏗️ Data Architecture & Pipeline
The workflow for this project follows a structured data pipeline:

### 1. Data Acquisition (Excel)
- Raw data was sourced in Excel format containing employee details, department names, base salaries, and overtime records.
- Performed data validation to ensure no duplicate `Employee_ID` entries.
- Initial cleanup of column headers and date formats.

### 2. Database Management (SQL)
- The cleaned Excel data was imported into a SQL database.
- SQL queries were written to perform transformations, such as:
  - Calculating the `Total_Salary` (Base + Allowances + Overtime).
  - Grouping data by month or department for aggregated views.
  - Filtering records to handle outliers in leave days or overtime pay.
- Example Logic:
  ```sql
  SELECT 
    Department, 
    AVG(Base_Salary) as Avg_Base, 
    SUM(Total_Salary) as Total_Exp
  FROM Payroll_Data 
  GROUP BY Department;
  Visualization (Power BI)
Connected Power BI to the SQL database using DirectQuery/Import mode.
Created a Star Schema data model for optimized performance.
Developed custom DAX measures for dynamic calculations (e.g., Year-over-Year growth, Average Overtime per Employee).
📈 Dashboard Key Features
Summary KPI Cards: Real-time display of Total Salary Expenditure, Headcount, and Total Overtime Hours.
Salary Distribution by Department: A bar chart comparing the financial weight of each department.
Overtime vs. Base Pay Analysis: A dual-axis chart showing how much the company spends on extra hours compared to fixed salaries.
Monthly Payroll Trends: A line chart depicting seasonal fluctuations in payroll costs.
Employee Leave Heatmap: Visualizes leave patterns and identifies potential absenteeism issues.
Interactive Slicers: Allows users to filter the entire dashboard by Department, Date Range, or Employee ID.
🔍 Key Insights from the Data
Departmental Costs: The Finance and IT departments typically account for the highest percentage of the payroll budget due to higher base salaries and technical allowances.
Overtime Trends: Significant spikes in overtime pay were observed in the Operations department during specific months, suggesting peak workload periods or staffing shortages.
Leave Impact: Departments with lower leave balances often show higher overtime productivity, indicating a potential correlation between staff presence and output.
Budget Allocation: Allowances make up approximately 10-15% of the total gross pay, highlighting the importance of benefits in the total compensation package.
