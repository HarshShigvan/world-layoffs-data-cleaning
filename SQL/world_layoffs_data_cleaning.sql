USE world_layoffs;

CREATE TABLE layoffs_staging LIKE layoffs;

INSERT INTO layoffs_staging
SELECT * FROM layoffs;


WITH duplicate_cte AS (
    SELECT *,
    ROW_NUMBER() OVER(
        PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
    ) AS row_num
    FROM layoffs_staging
)
SELECT *
FROM duplicate_cte
WHERE row_num > 1;

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` INT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO layoffs_staging2
SELECT *,
ROW_NUMBER() OVER(
    PARTITION BY company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions
) AS row_num
FROM layoffs_staging;

-- Delete duplicate rows
DELETE FROM layoffs_staging2
WHERE row_num > 1;

-- Verify (0 rows should be displayed)
SELECT * FROM layoffs_staging2
WHERE row_num > 1;

select * from layoffs_staging2;

SET SQL_SAFE_UPDATES = 0;

-- 1. Remove extra spaces in the company column
UPDATE layoffs_staging2
SET company = TRIM(company);

-- 2. Standardize the industry column ('Crypto Currency', 'CryptoCurrency' -> 'Crypto')
UPDATE layoffs_staging2
SET industry = 'Crypto'
WHERE industry LIKE 'Crypto%';

-- 3. Remove the trailing period from 'United States.' in the country column
UPDATE layoffs_staging2
SET country = TRIM(TRAILING '.' FROM country)
WHERE country LIKE 'United States%';

-- 4. Convert the date column from text to standard YYYY-MM-DD format
UPDATE layoffs_staging2
SET `date` = STR_TO_DATE(`date`, '%m/%d/%Y');

-- 5. Change the data type of the date column from TEXT to DATE
ALTER TABLE layoffs_staging2
MODIFY COLUMN `date` DATE;


SELECT DISTINCT industry FROM layoffs_staging2 ORDER BY 1;
SELECT DISTINCT country FROM layoffs_staging2 ORDER BY 1;
SELECT `date` FROM layoffs_staging2 LIMIT 5;


-- 1. Convert blank ('') values in the industry column to NULL
UPDATE layoffs_staging2
SET industry = NULL
WHERE industry = '';

-- 2. Populate missing industry values from other rows with the same company and location
UPDATE layoffs_staging2 t1
JOIN layoffs_staging2 t2
    ON t1.company = t2.company
    AND t1.location = t2.location
SET t1.industry = t2.industry
WHERE t1.industry IS NULL
  AND t2.industry IS NOT NULL;

-- 3. Verify (only 1 row for Bally's Interactive will remain NULL as it has no second entry)
SELECT *
FROM layoffs_staging2
WHERE industry IS NULL OR industry = '';


-- 1. Delete rows where both total_laid_off and percentage_laid_off are NULL
DELETE FROM layoffs_staging2
WHERE total_laid_off IS NULL
  AND percentage_laid_off IS NULL;

-- 2. Drop the temporary row_num column
ALTER TABLE layoffs_staging2
DROP COLUMN row_num;

-- 3. Verify the final cleaned table!
SELECT * FROM layoffs_staging2;
SELECT COUNT(*) FROM layoffs_staging2;