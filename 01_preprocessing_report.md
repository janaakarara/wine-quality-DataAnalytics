# Step 1: Data Integration & Preprocessing Report

**Script:** [01_preprocessing.R](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/01_preprocessing.R)  
**Console Output Log:** [01_preprocessing_output.txt](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/01_preprocessing_output.txt)  
**Output Dataset:** [winequality_combined.csv](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/winequality_combined.csv)

---

## 1. Data Loading & Merging
- Loaded [winequality-red.csv](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/data_raw/winequality-red.csv) (**1,599 rows**, 12 attributes) and [winequality-white.csv](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/data_raw/winequality-white.csv) (**4,898 rows**, 12 attributes) using semicolon (`;`) separation.
- Added `wine_type` (`"Red"` / `"White"`) and merged both datasets via `rbind()` into **6,497 raw records × 13 columns**.

## 2. Missing Values & Domain Validity Checks
- **Missing Values (`is.na`):** **0 missing values** across all 13 columns; no imputation needed.
- **Sign & Range Validation:**
  - **0 negative values** across all 11 physicochemical features.
  - **0 out-of-range `pH` values** (all within `2.72` to `4.01`, well inside `[0, 14]`).

## 3. Duplicate Detection & Removal
- Identified **1,177 exact duplicate rows** using `duplicated()`.
- Removed exact duplicates (`!duplicated(wine_raw)`), retaining **5,320 unique records**:
  - **Red wine:** 1,359 unique samples
  - **White wine:** 3,961 unique samples
- **Rationale:** Removing duplicates prevents identical records from distorting summary distributions or leaking across downstream splits.

## 4. Outlier Audit ($1.5 \times \text{IQR}$ Rule)
- Flagged univariate outliers per feature for transparency:
  - `fixed.acidity`: 304 | `volatile.acidity`: 279 | `chlorides`: 237 | `sulphates`: 163
  - `citric.acid`: 143 | `residual.sugar`: 141 | `pH`: 49 | `free.sulfur.dioxide`: 44
  - `total.sulfur.dioxide`: 10 | `density`: 3 | `alcohol`: 1
- **Decision:** Retained all flagged values because they represent valid chemical extremes (e.g., sweet late-harvest white wines reaching `65.80 g/dm³` residual sugar), not sensor or entry errors.

## 5. Feature Engineering & Output
- `wine_type`: Factor with levels `Red`, `White`
- `wine_type_num`: Numeric indicator (`1` = Red, `0` = White)
- `quality_class`: Ordered 3-tier factor — `Low` ($\le 4$: 236, 4.44%), `Medium` ($5\text{--}6$: 4,075, 76.60%), `High` ($\ge 7$: 1,009, 18.97%)
- `high_quality`: Binary factor — `Standard` ($<7$: 4,311, 81.03%), `High` ($\ge 7$: 1,009, 18.97%)
- Exported the final cleaned dataset (**5,320 rows × 16 columns**) to [winequality_combined.csv](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/winequality_combined.csv).
