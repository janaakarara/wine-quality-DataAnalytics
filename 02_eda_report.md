# Step 2: Exploratory Data Analysis (EDA) Report

**Script:** [02_eda.R](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/02_eda.R)  
**Console Output Log:** [02_eda_output.txt](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/02_eda_output.txt)  
**Input Dataset:** [winequality_combined.csv](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/winequality_combined.csv) ($n = 5,320$)

---

## 1. Descriptive Statistics Summary
- **`quality`:** Min = `3`, 1st Qu. = `5`, Median = `6`, Mean = `5.796`, 3rd Qu. = `6`, Max = `9`
- **`alcohol`:** Min = `8.00%`, 1st Qu. = `9.50%`, Median = `10.40%`, Mean = `10.55%`, 3rd Qu. = `11.40%`, Max = `14.90%`
- **`volatile.acidity`:** Min = `0.080`, Median = `0.300`, Mean = `0.3441`, Max = `1.580`
- **`residual.sugar`:** Min = `0.600`, Median = `2.700`, Mean = `5.048`, Max = `65.800`
- **`density`:** Min = `0.9871`, Median = `0.9947`, Mean = `0.9945`, Max = `1.0390`

---

## 2. Visualizations, Observations & Interpretations

### Chart 1: Quality Score Distribution & Quality Tiers
![Quality Distribution](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/plots/01_quality_distribution_barplot.png)
- **Observation:** Scores `5` and `6` dominate both Red (577 and 535) and White (1,175 and 1,788) wines; extreme scores (`3`, `8`, `9`) are rare (only 5 White wines and 0 Red wines scored `9`). The pie chart shows `Medium` (**76.6%**), `High` (**19.0%**), and `Low` (**4.4%**).
- **Interpretation:** The target variable is concentrated around average quality and imbalanced for `High` quality.

### Chart 2: Alcohol Histogram & Kernel Density Curve
![Alcohol Histogram and Density](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/plots/02_alcohol_hist_density.png)
- **Observation:** Alcohol is right-skewed (`Mean = 10.55%` > `Median = 10.40%`), peaking near `9.5%` with a secondary shoulder between `11%` and `12.5%`.
- **Interpretation:** The broad spread reflects differing fermentation styles across wine types.

### Chart 3: Physicochemical Boxplots by Quality Tier
![Boxplots by Quality Class](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/plots/03_boxplots_by_quality_class.png)
- **Observation:** `alcohol` rises sharply in the `High` tier (~11.6% median vs ~10.1% in `Low`/`Medium`), while `volatile.acidity` and `density` decrease as quality increases. `sulphates` medians remain relatively flat across tiers.
- **Interpretation:** Higher alcohol, lower volatile acidity, and lower density are the primary chemical signatures of high-quality wine.

### Chart 4: Red vs. White Wine Comparison
![Wine Type Comparison](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/plots/04_wine_type_comparison_boxplots.png)
- **Observation:** Red wines have noticeably higher `volatile.acidity` and `chlorides`, whereas White wines have substantially higher `total.sulfur.dioxide` and `residual.sugar` (up to `65.8 g/dm³`).
- **Interpretation:** Red and white wines occupy distinct chemical regions, confirming `wine_type` is an essential grouping attribute.

### Chart 5: Scatter Plots (Alcohol vs. Quality & Alcohol vs. Density)
![Scatter Plots](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/plots/05_scatter_alcohol_density_quality.png)
- **Observation:** `alcohol` shows a clear upward linear trend with `quality`, and a strong negative linear relationship with `density` for both Red and White wines.
- **Interpretation:** Because ethanol is less dense than water and sugar, higher alcohol lowers wine density.

### Chart 6: Correlation Matrix Heatmap
![Correlation Heatmap](file:///c:/Users/Dell/Documents/ASU/BigData/bgDataProject/plots/06_correlation_heatmap.png)
- **Observation:** `quality` correlates most strongly with `alcohol` (`+0.4694`), followed negatively by `density` (`-0.3264`), `volatile.acidity` (`-0.2652`), and `chlorides` (`-0.2021`). Strong inter-feature correlations exist between `free.sulfur.dioxide` & `total.sulfur.dioxide` (`+0.72`), `alcohol` & `density` (`-0.67`), and `residual.sugar` & `density` (`+0.52`).
- **Interpretation:** Alcohol and volatile acidity are the strongest chemical predictors of sensory quality, while density is strongly collinear with alcohol and residual sugar.
