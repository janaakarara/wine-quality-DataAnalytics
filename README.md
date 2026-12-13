# Wine Quality: Data Preprocessing & Exploratory Data Analysis

A Big Data Analytics project applying **Data Integration, Cleaning, Feature Engineering, and Exploratory Data Analysis (EDA)** in R to the UCI Wine Quality dataset (Portuguese *Vinho Verde* red and white wines).

## Project Structure

- `data_raw/` — Raw UCI Wine Quality datasets (`winequality-red.csv`, `winequality-white.csv`, `winequality.names`)
- `01_preprocessing.R` — Step 1: Merges red & white datasets, audits missing values & domain validity, removes 1,177 exact duplicates, performs IQR outlier inspection, engineers `quality_class` and `high_quality`, and exports `winequality_combined.csv`
- `01_preprocessing_output.txt` — Console log from `01_preprocessing.R`
- `01_preprocessing_report.md` — Detailed preprocessing methodology and results
- `winequality_combined.csv` — Cleaned, unified dataset (5,320 unique observations × 16 columns)
- `02_eda.R` — Step 2: Computes descriptive statistics, correlation matrix, and generates 6 base-R EDA visualizations
- `02_eda_output.txt` — Console log from `02_eda.R`
- `02_eda_report.md` — Detailed EDA findings, chart observations, and interpretations
- `plots/` — Generated EDA charts (`01_quality_distribution_barplot.png` through `06_correlation_heatmap.png`)

## How to Run

```bash
Rscript 01_preprocessing.R
Rscript 02_eda.R
```
