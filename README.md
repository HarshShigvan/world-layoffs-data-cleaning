<div align="center">

<img src="https://capsule-render.vercel.app/api?type=venom&height=220&text=World%20Layoffs&fontSize=55&fontColor=ffffff&stroke=6366f1&strokeWidth=2&animation=fadeIn&desc=Data%20Cleaning%20%7C%20MySQL&descSize=18&descAlignY=70&color=0:0f172a,100:312e81" width="100%"/>

<br/>

### Transforming Raw Data into Clean & Reliable Data

<p>
  <img src="https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white"/>
  <img src="https://img.shields.io/badge/SQL-025E8C?style=for-the-badge&logo=postgresql&logoColor=white"/>
  <img src="https://img.shields.io/badge/MySQL_Workbench-4479A1?style=for-the-badge&logo=mysql&logoColor=white"/>
</p>

</div>

---

## 📌 Project Overview

This project focuses on cleaning and standardizing a raw global layoffs dataset using **MySQL**.

The objective is to transform messy, inconsistent, and incomplete data into a clean and structured dataset suitable for downstream **Exploratory Data Analysis (EDA)** and data visualization.

The project demonstrates practical SQL skills through data cleaning, standardization, duplicate removal, handling missing values, and data type conversion.

---

## 🛠️ Tech Stack & Tools

| Category | Technologies |
|---|---|
| Database | MySQL |
| IDE | MySQL Workbench |
| Query Language | SQL |
| Data Manipulation | UPDATE, DELETE, ALTER |
| Advanced SQL | CTEs, Window Functions, Self-Joins |
| Data Cleaning | TRIM, STR_TO_DATE, NULL Handling |

---

## 📊 Dataset Summary

| Metric | Details |
|---|---|
| Dataset | Global Layoffs |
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
└── README.md
```

---

## 🔄 Data Cleaning Workflow

### 1. Staging Table Creation

- Created a duplicate staging table from the original `layoffs` table.
- Preserved the original dataset to avoid modifying raw data.
- Performed all cleaning operations on staging tables.

### 2. Removing Duplicate Records

- Used `ROW_NUMBER()` window function to identify duplicate records.
- Applied `PARTITION BY` across all columns.
- Used a CTE to identify duplicate rows.
- Created `layoffs_staging2` with an additional `row_num` column.
- Removed duplicate records where `row_num > 1`.

### 3. Data Standardization

- Used `TRIM()` to remove unwanted whitespace from company names.
- Standardized inconsistent industry names such as `Crypto Currency` and `CryptoCurrency` into `Crypto`.
- Removed trailing periods from country names using `TRIM()`.
- Converted the date column from `TEXT` to `DATE` using `STR_TO_DATE()`.
- Standardized date formatting to `YYYY-MM-DD`.

### 4. Handling NULL & Missing Values

- Converted empty strings (`''`) into `NULL` values in the industry column.
- Used a self-join on company and location to populate missing industry values.
- Retrieved missing industry information from existing records of the same company.
- Retained NULL values in numerical columns where reliable values could not be determined.

### 5. Removing Unnecessary Data

- Removed records where both `total_laid_off` and `percentage_laid_off` were NULL.
- Dropped the temporary `row_num` helper column.
- Ensured the final dataset was clean and ready for analysis.

---

## 📈 Project Results

<div align="center">

| Metric | Result |
|:---:|:---:|
| 📥 Raw Records | **2,361** |
| 🧹 Cleaned Records | **1,995** |
| 🗑️ Records Removed | **366** |
| 📊 Total Columns | **9** |

</div>

### Key Outcomes

- Removed duplicate records.
- Standardized inconsistent text values.
- Converted date strings into proper SQL DATE format.
- Handled missing and NULL values.
- Improved overall data consistency.
- Prepared a clean dataset for further EDA.

---

## ▶️ How to Run the Project

1. Open MySQL Workbench.
2. Create a database named `world_layoffs`.
3. Import `layoffs.csv` into a table named `layoffs`.
4. Open `
world_layoffs_data_cleaning.sql`.
5. Execute the SQL queries step by step.
6. Verify the cleaned data in `layoffs_staging2`.
7. Export the final cleaned dataset as `layoffs_staging2.csv`.

---

## 🎯 Key SQL Concepts Learned

- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- Common Table Expressions (CTEs)
- Window Functions (`ROW_NUMBER`)
- Self-Joins
- String Functions (`TRIM`)
- Date Functions (`STR_TO_DATE`)
- NULL Handling
- Data Type Conversion
- Duplicate Removal

---

<div align="center">

### 💡 Project Goal

**Clean Data → Reliable Data → Better Analysis**

<br/>

<img src="https://capsule-render.vercel.app/api?type=rect&color=0:0f172a,100:312e81&height=80&section=footer&text=Thanks%20for%20Visiting!&fontSize=24&fontColor=ffffff&animation=fadeIn" width="100%"/>

</div>
