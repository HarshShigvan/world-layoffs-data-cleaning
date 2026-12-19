<div align="center">

<img src="https://capsule-render.vercel.app/api?type=venom&height=220&text=World%20Layoffs&fontSize=55&fontColor=ffffff&stroke=6366f1&strokeWidth=2&animation=fadeIn&desc=Data%20Cleaning%20%7C%20SQL%20EDA%20%7C%20MySQL&descSize=18&descAlignY=70&color=0:0f172a,100:312e81" width="100%"/>

<br/>

### Transforming Raw Data into Clean & Meaningful Insights

<p>
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=postgresql&logoColor=white"/>
  <img src="https://img.shields.io/badge/MySQL_Workbench-4479A1?style=for-the-badge&logo=mysql&logoColor=white"/>
</p>

</div>

---

## 📌 Project Overview

This project focuses on **Data Cleaning and Exploratory Data Analysis (EDA)** using MySQL on a global layoffs dataset covering **March 2020 – March 2023**.

The objective is to transform raw, inconsistent data into a clean and structured dataset, followed by SQL-based analysis to identify global layoff trends, monthly progression, and the most affected companies, industries, and countries.

The project is divided into two parts:

- **Part 1 – Data Cleaning:** Cleaned and standardized the raw dataset using SQL.
- **Part 2 – Exploratory Data Analysis (EDA):** Analyzed layoff trends using aggregations, CTEs, and window functions.

---

## 🛠️ Tech Stack & Tools

| Category | Technologies |
|---|---|
| Database | MySQL |
| IDE | MySQL Workbench |
| Query Language | SQL |
| Data Manipulation | CREATE, UPDATE, DELETE, ALTER |
| Advanced SQL | CTEs, Window Functions, Self-Joins |
| Data Cleaning | TRIM, STR_TO_DATE, NULL Handling |
| Data Analysis | GROUP BY, Aggregations, Ranking |

---

## 📊 Dataset Summary

| Metric | Details |
|---|---|
| Dataset | Global Layoffs |
| Time Period | March 2020 – March 2023 |
| Source File | `layoffs.csv` |
| Raw Records | 2,361 |
| Cleaned Records | 1,995 |
| Records Removed | 366 |
| Columns | 9 |

**Dataset Columns:**

- `company`
- `location`
- `industry`
- `total_laid_off`
- `percentage_laid_off`
- `date`
- `stage`
- `country`
- `funds_raised_millions`

---

## 📁 Repository Structure

```text
World-Layoffs-Data-Cleaning/
│
├── layoffs.csv
│
├── world_layoffs_data_cleaning.sql
│
├── layoffs_staging2.csv
│
├── layoffs_eda.sql
│
└── README.md
```

---

# 🧹 Part 1: Data Cleaning

## 🔄 Data Cleaning Workflow

### 1. Staging Table Creation

- Created `layoffs_staging` and `layoffs_staging2` as staging tables.
- Preserved the original raw dataset to avoid modifying source data.
- Performed all cleaning operations on staging tables.

### 2. Removing Duplicate Records

- Used `ROW_NUMBER()` window function to identify duplicate records.
- Applied `PARTITION BY` across all columns.
- Used a CTE to identify duplicate rows.
- Removed duplicate records where `row_num > 1`.

### 3. Data Standardization

- Used `TRIM()` to remove unwanted whitespace from company names.
- Standardized inconsistent industry names such as `Crypto Currency` and `CryptoCurrency` into `Crypto`.
- Removed trailing periods from country names using `TRIM()`.
- Converted the date column from `TEXT` to `DATE` using `STR_TO_DATE()`.
- Standardized date format to `YYYY-MM-DD`.

### 4. Handling NULL & Missing Values

- Converted empty strings (`''`) into `NULL` values in the industry column.
- Used a self-join on company and location to populate missing industry values.
- Retrieved missing industry information from existing records of the same company.
- Removed records where both `total_laid_off` and `percentage_laid_off` were NULL.
- Dropped the temporary `row_num` helper column.

---

# 📈 Part 2: Exploratory Data Analysis (EDA)

Performed SQL-based analysis on the cleaned dataset to identify patterns, trends, and insights.

### 1. Basic Data Exploration

- Identified the maximum number of layoffs in a single record: **12,000**.
- Identified the maximum layoff percentage: **100%**.
- Filtered companies with 100% layoffs using `percentage_laid_off = 1`.
- Sorted results by `total_laid_off` and `funds_raised_millions`.

### 2. Date Range Analysis

Identified the overall date range of layoffs:

| Metric | Date |
|---|---|
| Earliest Layoff | 2020-03-11 |
| Latest Layoff | 2023-03-06 |

### 3. Group By Analysis

Analyzed total layoffs using `SUM(total_laid_off)` across different categories.

- **By Company:** Identified companies with the highest total layoffs.
- **By Industry:** Compared layoffs across different industries.
- **By Country:** Identified the United States as the most affected country, followed by India.
- **By Year:** Analyzed yearly layoff trends using `YEAR(date)`.
- **By Stage:** Identified Post-IPO companies as having the highest total layoffs.

### 4. Rolling Total – Monthly Progression

- Extracted year and month using `SUBSTRING(date, 1, 7)`.
- Grouped layoffs by month.
- Created a CTE named `Rolling_Total`.
- Used `SUM(total_off) OVER(ORDER BY MONTH)` to calculate cumulative layoffs.
- Tracked the monthly progression of layoffs over the dataset period.

**Key Finding:** The cumulative layoffs reached approximately **383,000+** across the analyzed period.

### 5. Top 5 Companies Per Year

Used multiple CTEs and window functions to identify the top five companies with the highest layoffs for each year.

**Analysis Workflow:**

- Created `Company_Year` CTE to calculate total layoffs by company and year.
- Created `Company_Year_Rank` CTE to rank companies.
- Used `DENSE_RANK()` with `PARTITION BY years ORDER BY total_laid_off DESC`.
- Filtered results using `Ranking <= 5`.

**Yearly #1 Companies:**

| Year | Company |
|:---:|---|
| 2020 | Uber |
| 2021 | ByteDance |
| 2022 | Meta |
| 2023 | Google |

---

## 📊 Project Results

<div align="center">

| Metric | Result |
|:---:|:---:|
| 📥 Raw Records | **2,361** |
| 🧹 Cleaned Records | **1,995** |
| 🗑️ Records Removed | **366** |
| 📊 Total Columns | **9** |
| 📅 Analysis Period | **2020 – 2023** |
| 📈 Cumulative Layoffs | **383,000+** |

</div>

### Key Outcomes

- Cleaned and standardized raw global layoffs data.
- Removed duplicate and unnecessary records.
- Handled missing and NULL values.
- Converted date strings into proper SQL DATE format.
- Identified the most affected companies, industries, and countries.
- Analyzed yearly and monthly layoff trends.
- Calculated cumulative layoffs using window functions.
- Identified the top five companies by layoffs for each year.

---

## 🎯 Key SQL Concepts Used

| Category | SQL Concepts |
|---|---|
| DDL & DML | CREATE, UPDATE, DELETE, ALTER |
| CTEs | Single & Multiple CTEs |
| Window Functions | ROW_NUMBER(), SUM() OVER(), DENSE_RANK() |
| Joins | Self-Joins |
| String Functions | TRIM(), SUBSTRING() |
| Date Functions | STR_TO_DATE(), YEAR(), MIN(), MAX() |
| Aggregations | SUM(), GROUP BY, ORDER BY |
| Data Cleaning | Duplicate Removal, NULL Handling |
| Data Transformation | Data Type Conversion |

---

## ▶️ How to Run the Project

1. Open MySQL Workbench.
2. Create a database named `world_layoffs`.
3. Import `layoffs.csv` into a table named `layoffs`.
4. Open `world_layoffs_data_cleaning.sql`.
5. Execute the cleaning queries step by step.
6. Verify the cleaned data in `layoffs_staging2`.
7. Open `layoffs_eda.sql`.
8. Execute the EDA queries to explore layoff trends and insights.

---

<div align="center">

### 💡 Project Goal

**Raw Data → Clean Data → Exploratory Analysis → Meaningful Insights**

<br/>

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0f172a,100:312e81&height=80&section=footer&text=Thanks%20for%20Visiting!&fontSize=24&fontColor=ffffff&animation=fadeIn" width="100%"/>

</div>
