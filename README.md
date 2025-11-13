# YouTube Data Cleaning Project

This project demonstrates my data cleaning process on a YouTube layoffs dataset.

## Files
- `layoffs_data.csv`: Raw dataset before cleaning.
- `data_cleaning.sql`: SQL script to clean and prepare the data.

## Cleaning steps
- Removed duplicate rows.
- Trimmed whitespace in company names.
- Standardized country names (e.g., 'United States.').
- Replaced blank industry values with NULL.
- Populated missing industry values using matching company rows.
- Removed rows with null layoffs data.
- Removed helper columns used during cleaning.

## Tools
- PostgreSQL
- VS Code
- GitHub

---

Feel free to explore and use this project as a reference.
