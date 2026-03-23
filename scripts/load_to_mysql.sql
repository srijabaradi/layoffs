USE layoffs_db;
DESCRIBE layoffs;

SELECT company, location_hq, industry, laid_off, percentage, date_layoffs, stage, country, money_raised_in__mil,
COUNT(*) as count
FROM layoffs
GROUP BY company, location_hq, industry, laid_off, percentage, date_layoffs, stage, country, money_raised_in__mil
HAVING count > 1;

ALTER TABLE layoffs
ADD COLUMN date_clean DATE;

SET SQL_SAFE_UPDATES = 0;

UPDATE layoffs
SET date_clean = STR_TO_DATE(date_layoffs, '%Y-%m-%d');

ALTER TABLE layoffs 
ADD COLUMN percentage_clean INT;

UPDATE layoffs
SET percentage_clean = percentage;

UPDATE layoffs
SET country = TRIM(country);

SELECT *
FROM layoffs
WHERE laid_off IS NULL;

SELECT *
FROM layoffs 
WHERE industry IS NULL OR industry = '';

SELECT company, SUM(laid_off) AS total_laid_off
FROM layoffs
GROUP BY company
ORDER BY total_laid_off DESC
LIMIT 10;

SELECT date_clean, SUM(laid_off) AS total_laid_off
FROM layoffs
GROUP BY date_clean
ORDER BY date_clean;

SELECT 
    DATE_FORMAT(date_clean, '%Y-%m') AS month,
    SUM(laid_off) AS total_laid_off
FROM layoffs
GROUP BY DATE_FORMAT(date_clean, '%Y-%m')
ORDER BY month;

SELECT industry, SUM(laid_off) AS total_laid_off
FROM layoffs
GROUP BY industry
ORDER BY total_laid_off DESC;

SELECT country, SUM(laid_off) AS total_laid_off
FROM layoffs
GROUP BY country
ORDER BY total_laid_off DESC;

CREATE TABLE layoffs_final AS
SELECT 
    company,
    location_hq,
    industry,
    laid_off,
    percentage_clean AS percentage,
    date_clean AS date,
    stage,
    country,
    money_raised_in__mil AS funds_raised
FROM layoffs;

SELECT * FROM layoffs_final LIMIT 10;