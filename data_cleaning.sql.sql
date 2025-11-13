select *
FROM layoffs_backup
-- 1. Delete duplicates using ROW_NUMBER()

WITH duplicates AS (
  SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY company, location, industry, total_laid_off, 
                   percentage_laid_off, date, stage, country, funds_raised_millions
      ORDER BY company
    ) AS row_num
  FROM layoffs_backup
)
SELECT * 
FROM duplicates

CREATE TABLE layoffs_backup3 AS (
SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY company, location, industry, total_laid_off, 
                   percentage_laid_off, date, stage, country, funds_raised_millions
      ORDER BY company
    ) AS row_num
  FROM layoffs_backup)

  SELECT * 
  FROM layoffs_backup3
  WHERE row_num =1

 DELETE
  FROM layoffs_backup3
  WHERE row_num >1


-- 2. Trim spaces from company names
UPDATE layoffs_backup3
SET company = TRIM(company);

-- 3. Standardize 'United States.' country entries by removing trailing dots
UPDATE layoffs_backup3
SET country = 'United States'
WHERE country LIKE 'United States.';

SELECT DISTINCT country
FROM layoffs_backup3
ORDER BY 1
 

-- 4. Replace blank industry with NULL
UPDATE layoffs_backup3
SET industry= NULL
WHERE industry = '';

-- 4 (continued). Populate NULL industry values by joining on company
UPDATE layoffs_backup3  AS t1
SET industry = t2.industry
FROM layoffs_backup3  AS t2
WHERE t1.company = t2.company
  AND t1.industry IS NULL
  AND t2.industry IS NOT NULL;

   SELECT * 
  FROM layoffs_backup3
 

-- 5. Delete rows where both total_laid_off AND percentage_laid_off are NULL
DELETE 
FROM layoffs_backup3
WHERE total_laid_off IS NULL AND 
    percentage_laid_off IS NULL;

-- 6. Drop the temporary 'row_num' column (if it exists)
ALTER TABLE layoffs_backup3
DROP COLUMN row_num;

 SELECT * 
  FROM layoffs_backup3;