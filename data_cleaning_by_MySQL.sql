create database
world_layoffs;

select *
from layoffs;
-- 1. Remove Duplicates
-- 2. Standarized the data
-- 3. Remove null or blanks values
-- 4. Remove any column or row

select *,
row_number() over(
partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs
order by row_num desc;

with duplicate_cte as (
select *, row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs
)
select *
from duplicate_cte
where row_num > 1;

CREATE TABLE `layoffs_staging` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from layoffs_staging;

insert into layoffs_staging
select *, row_number() over(partition by company, location, industry, total_laid_off, percentage_laid_off, `date`, stage, country, funds_raised_millions) as row_num
from layoffs;

select *
from layoffs_staging;

select *
from layoffs_staging
where row_num > 1;

delete
from layoffs_staging
where row_num > 1;

select *
from layoffs_staging;

-- Standarizing data

select company, trim(company)
from layoffs_staging;

update layoffs_staging
set company = trim(company);

select distinct industry
from layoffs_staging
order by 1;

select *
from layoffs_staging
where industry like 'Crypto%';

update layoffs_staging
set industry = 'Crypto'
where industry like 'Crypto%';

select *
from layoffs_staging;

update layoffs_staging
set country = 'United States'
where country like 'United States%';

update layoffs_staging
set `date` = str_to_date(`date`, '%m/%d/%Y');

alter table layoffs_staging
modify column `date` date;

select *
from layoffs_staging;

select *
from layoffs_staging
where total_laid_off is null and
percentage_laid_off is null;

select *
from layoffs_staging
where industry is null or
industry = '';

select *
from layoffs_staging
where company = 'Airbnb';

update layoffs_staging
set industry = null
where industry = '';

select t1.industry, t2.industry
from layoffs_staging as t1
join layoffs_staging as t2
	on t1.company = t2.company
where (t1.industry is null or t1.industry = '')
and t2.industry is not null;

update layoffs_staging t1
join layoffs_staging t2
    on t1.company = t2.company
set t1.industry = t2.industry
where (t1.industry is null or t1.industry = '')
  and t2.industry is not null;
  
  select *
  from layoffs_staging;
  
  select *
from layoffs_staging
where total_laid_off is null and
percentage_laid_off is null;

delete
from layoffs_staging
where total_laid_off is null and
percentage_laid_off is null;

select *
from layoffs_staging;

alter table layoffs_staging
drop column row_num;