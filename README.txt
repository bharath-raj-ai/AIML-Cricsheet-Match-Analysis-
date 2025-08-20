# Cricsheet Match Data Analysis

This ZIP contains:
- Project-cic-sheet-analysis.ipynb: Full Jupyter notebook implementing scraping, data processing, SQL, and analysis.
- README.txt: Instructions for running and delivering the project.

## How to Run
1. Install requirements: `pip install -r requirements.txt` (see below for major libraries).
2. Run all notebook cells in sequence: scrape JSON, process, generate SQLite DB, queries, and export CSVs.
3. Open Power BI and connect to generated CSVs or database.
4. Use README and notebook for troubleshooting and methodology explanations.

## Major Dependencies (install if missing)
- selenium
- pandas
- sqlalchemy
- tqdm
- matplotlib, seaborn, plotly (for EDA)

## Essentials To Check Before Delivery
- Validate all data is scraped, parsed, and loaded correctly.
- Review all SQL queries and visualizations for accuracy.
- Refresh Power BI visuals with the latest data.
- Check that code is clean, with comments, and report is updated.
- Present results in clear dashboards and documentation.

For more, refer to the full project PDF instructions.
