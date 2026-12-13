# ==============================================================================
# Step 2: Exploratory Data Analysis (EDA) & Visualizations
# Input: winequality_combined.csv (produced by 01_preprocessing.R)
# ==============================================================================

if (!dir.exists("plots")) {
  dir.create("plots")
}

cat("======================================================================\n")
cat("STEP 2: EXPLORATORY DATA ANALYSIS (EDA)\n")
cat("======================================================================\n")

# 2.1 Load cleaned dataset
wine_clean <- read.csv("winequality_combined.csv", header = TRUE)
wine_clean$wine_type <- factor(wine_clean$wine_type, levels = c("Red", "White"))
wine_clean$quality_class <- factor(wine_clean$quality_class, levels = c("Low", "Medium", "High"))
wine_clean$high_quality <- factor(wine_clean$high_quality, levels = c("Standard", "High"))

feature_cols <- c(
  "fixed.acidity", "volatile.acidity", "citric.acid", "residual.sugar",
  "chlorides", "free.sulfur.dioxide", "total.sulfur.dioxide", "density",
  "pH", "sulphates", "alcohol"
)

# 2.2 Descriptive Statistics
cat("\nQuality score distribution (Red vs White):\n")
print(table(wine_clean$quality, wine_clean$wine_type))

cat("\nQuality tier counts and percentages:\n")
print(table(wine_clean$quality_class))
print(round(prop.table(table(wine_clean$quality_class)) * 100, 2))

cat("\nSummary statistics of cleaned dataset:\n")
print(summary(wine_clean[, c(feature_cols, "quality", "wine_type", "quality_class")]))

# 2.3 Correlation Matrix
cor_vars <- c(feature_cols, "quality")
cor_mat <- cor(wine_clean[, cor_vars])
cat("\nCorrelations with quality (sorted):\n")
print(round(sort(cor_mat["quality", ], decreasing = TRUE), 4))

# 2.4 EDA Visualizations (Base R)

# Plot 1: Quality Distribution Barplot (Red vs White) & Quality Class Pie Chart
png("plots/01_quality_distribution_barplot.png", width = 1200, height = 550, res = 120)
par(mfrow = c(1, 2), mar = c(5, 4, 4, 2) + 0.1)

qual_tab <- table(wine_clean$wine_type, wine_clean$quality)
barplot(
  qual_tab,
  beside = TRUE,
  col = c("#B22222", "#E6B800"),
  main = "Wine Quality Score Distribution by Type",
  xlab = "Sensory Quality Score (0-10)",
  ylab = "Number of Samples",
  legend.text = rownames(qual_tab),
  args.legend = list(x = "topright", bty = "n")
)
grid(nx = NA, ny = NULL)

cls_tab <- table(wine_clean$quality_class)
cls_pct <- round(cls_tab / sum(cls_tab) * 100, 1)
cls_lbl <- paste0(names(cls_tab), "\n(", cls_tab, ", ", cls_pct, "%)")
pie(
  cls_tab,
  labels = cls_lbl,
  col = c("#D9534F", "#5BC0DE", "#5CB85C"),
  main = "Proportion of Wine Quality Tiers"
)
dev.off()

# Plot 2: Histogram + Density Overlay of Alcohol Content
png("plots/02_alcohol_hist_density.png", width = 900, height = 550, res = 120)
par(mfrow = c(1, 1))
hist(
  wine_clean$alcohol,
  prob = TRUE,
  breaks = 25,
  col = "lightgray",
  border = "white",
  main = "Histogram and Density Curve of Alcohol Content",
  xlab = "Alcohol (% vol)",
  ylab = "Density"
)
lines(density(wine_clean$alcohol), col = "#1F77B4", lwd = 2.5)
abline(v = mean(wine_clean$alcohol), col = "#D62728", lwd = 2, lty = 2)
abline(v = median(wine_clean$alcohol), col = "#2CA02C", lwd = 2, lty = 3)
legend(
  "topright",
  legend = c(
    "Kernel Density",
    paste0("Mean = ", round(mean(wine_clean$alcohol), 2), "%"),
    paste0("Median = ", round(median(wine_clean$alcohol), 2), "%")
  ),
  col = c("#1F77B4", "#D62728", "#2CA02C"),
  lty = c(1, 2, 3),
  lwd = c(2.5, 2, 2),
  bty = "n"
)
dev.off()

# Plot 3: Multi-panel Boxplots by Quality Class
png("plots/03_boxplots_by_quality_class.png", width = 1100, height = 850, res = 120)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))
box_cols <- c("#D9534F", "#5BC0DE", "#5CB85C")

boxplot(alcohol ~ quality_class, data = wine_clean, col = box_cols,
        main = "Alcohol vs Quality Tier", xlab = "Quality Tier", ylab = "Alcohol (% vol)")
boxplot(volatile.acidity ~ quality_class, data = wine_clean, col = box_cols,
        main = "Volatile Acidity vs Quality Tier", xlab = "Quality Tier", ylab = "Volatile Acidity (g/dm3)")
boxplot(density ~ quality_class, data = wine_clean, col = box_cols,
        main = "Density vs Quality Tier", xlab = "Quality Tier", ylab = "Density (g/cm3)")
boxplot(sulphates ~ quality_class, data = wine_clean, col = box_cols,
        main = "Sulphates vs Quality Tier", xlab = "Quality Tier", ylab = "Sulphates (g/dm3)")
dev.off()

# Plot 4: Red vs White Physicochemical Comparison Boxplots
png("plots/04_wine_type_comparison_boxplots.png", width = 1100, height = 850, res = 120)
par(mfrow = c(2, 2), mar = c(4, 4, 3, 1))
type_cols <- c("#B22222", "#E6B800")

boxplot(volatile.acidity ~ wine_type, data = wine_clean, col = type_cols,
        main = "Volatile Acidity: Red vs White", xlab = "Wine Type", ylab = "Volatile Acidity (g/dm3)")
boxplot(total.sulfur.dioxide ~ wine_type, data = wine_clean, col = type_cols,
        main = "Total Sulfur Dioxide: Red vs White", xlab = "Wine Type", ylab = "Total SO2 (mg/dm3)")
boxplot(residual.sugar ~ wine_type, data = wine_clean, col = type_cols,
        main = "Residual Sugar: Red vs White", xlab = "Wine Type", ylab = "Residual Sugar (g/dm3)")
boxplot(chlorides ~ wine_type, data = wine_clean, col = type_cols,
        main = "Chlorides: Red vs White", xlab = "Wine Type", ylab = "Chlorides (g/dm3)")
dev.off()

# Plot 5: Scatter Plots (Alcohol vs Quality & Alcohol vs Density)
png("plots/05_scatter_alcohol_density_quality.png", width = 1200, height = 550, res = 120)
par(mfrow = c(1, 2), mar = c(4, 4, 3, 1))

plot(
  jitter(wine_clean$quality, amount = 0.2),
  wine_clean$alcohol,
  pch = 19,
  cex = 0.5,
  col = rgb(0.12, 0.47, 0.71, 0.35),
  main = "Alcohol Content vs Wine Quality",
  xlab = "Quality Score (jittered)",
  ylab = "Alcohol (% vol)"
)
abline(lm(alcohol ~ quality, data = wine_clean), col = "#D62728", lwd = 2.5)

pt_cols <- ifelse(wine_clean$wine_type == "Red", rgb(0.7, 0.13, 0.13, 0.4), rgb(0.9, 0.72, 0.0, 0.4))
plot(
  wine_clean$alcohol,
  wine_clean$density,
  pch = 19,
  cex = 0.5,
  col = pt_cols,
  ylim = c(0.985, 1.005),
  main = "Alcohol vs Density by Wine Type",
  xlab = "Alcohol (% vol)",
  ylab = "Density (g/cm3)"
)
legend("topright", legend = c("Red", "White"), col = c("#B22222", "#E6B800"), pch = 19, bty = "n")
dev.off()

# Plot 6: Correlation Heatmap
png("plots/06_correlation_heatmap.png", width = 1000, height = 900, res = 120)
n_vars <- ncol(cor_mat)

par(mar = c(8, 8, 3, 2))
pal <- colorRampPalette(c("#2166AC", "#F7F7F7", "#B2182B"))(100)
image(1:n_vars, 1:n_vars, t(cor_mat[n_vars:1, ]), col = pal, zlim = c(-1, 1),
      axes = FALSE, xlab = "", ylab = "", main = "Correlation Matrix of Wine Physicochemical Attributes")
axis(1, at = 1:n_vars, labels = colnames(cor_mat), las = 2, cex.axis = 0.85)
axis(2, at = 1:n_vars, labels = rev(rownames(cor_mat)), las = 2, cex.axis = 0.85)
for (i in 1:n_vars) {
  for (j in 1:n_vars) {
    val <- cor_mat[n_vars - j + 1, i]
    text(i, j, sprintf("%.2f", val), cex = 0.65, col = ifelse(abs(val) > 0.55, "white", "black"))
  }
}
dev.off()

cat("\nEDA COMPLETED SUCCESSFULLY. 6 plots saved to plots/\n")
