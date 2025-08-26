Layoffs Data Cleaning (SQL Project)

This project demonstrates a complete data-cleaning workflow on a real-world layoffs dataset using MySQL.
The dataset contains information on company layoffs across industries, including company names, locations, industries, funding, and layoff counts.

The goal is to transform the raw dataset into a clean, standardized version ready for further analysis or visualization.

📂 Project Structure

├── data/
│   ├── layoffs.csv              # Raw dataset
│   ├── Cleaned_layoffs.csv      # Final cleaned dataset
├── sql/
│   └── data_cleaning_by_MySQL.sql   # SQL cleaning script
└── README.md

## Tools Used

MySQL (Data cleaning and transformation)

MySQL Workbench (query execution & testing)

GitHub (project versioning & sharing)

## Data Cleaning Steps:

1. Remove Duplicates

Used ROW_NUMBER() with PARTITION BY on all key columns.

Removed duplicate rows to ensure unique records.

delete
from layoffs_staging
where row_num > 1;

2. Standardize Data

Trimmed extra spaces from company names.

Standardized industry names (e.g., "Crypto%" → "Crypto").

Corrected country names ("United States%" → "United States").

Converted date column from text → proper DATE format (YYYY-MM-DD).

update layoffs_staging
set company = trim(company);

update layoffs_staging
set industry = 'Crypto'
where industry like 'Crypto%';

3. Handle Null or Missing Values

Replaced missing industry values using self-join (matched by company).

Deleted rows where both total_laid_off and percentage_laid_off were null (incomplete data).

update layoffs_staging t1
join layoffs_staging t2
    on t1.company = t2.company
set t1.industry = t2.industry
where (t1.industry is null or t1.industry = '')
  and t2.industry is not null;

4. Final Cleanup

Dropped helper column row_num.

Ensured consistent column types (DATE, INT, VARCHAR).

Final Output:

Raw data: contained duplicates, inconsistent text, and null values.

Cleaned data: standardized company/industry names, formatted dates, no duplicates, reduced null values.

Final dataset: [Cleaned_layoffs.csv]

## Next Steps:

Perform EDA (Exploratory Data Analysis) in Python or SQL.

Build dashboards in Tableau / Power BI / Looker Studio.

Analyze layoff trends by year, industry, country, funding stage.

## Key Learnings

How to structure a SQL-based data-cleaning pipeline.

Importance of standardization in categorical data.

Handling duplicates and null values in real-world datasets.

Author: Muhammad Akbar Khan
Master’s student in Applied Mathematics | Data Enthusiast