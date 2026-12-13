# ==============================================================================
# Step 1: Data Integration & Preprocessing
# Dataset: UCI Wine Quality (Red & White Vinho Verde Wines)
# ==============================================================================

cat("======================================================================\n")
cat("STEP 1: DATA LOADING, INTEGRATION & PREPROCESSING\n")
cat("======================================================================\n")

# 1.1 Load raw semicolon-delimited datasets
red_raw   <- read.csv("data_raw/winequality-red.csv", sep = ";", header = TRUE)
white_raw <- read.csv("data_raw/winequality-white.csv", sep = ";", header = TRUE)

# Add wine_type identifier before merging
red_raw$wine_type   <- "Red"
white_raw$wine_type <- "White"

# Merge into a single unified dataframe
wine_raw <- rbind(red_raw, white_raw)

cat("Red wine raw rows:  ", nrow(red_raw), "\n")
cat("White wine raw rows:", nrow(white_raw), "\n")
cat("Combined raw rows:  ", nrow(wine_raw), " | Columns:", ncol(wine_raw), "\n")
cat("\nColumn names:\n")
print(names(wine_raw))

# 1.2 Missing values check
na_counts <- colSums(is.na(wine_raw))
cat("\nMissing values per column:\n")
print(na_counts)
cat("Total missing values:", sum(na_counts), "\n")

# 1.3 Duplicate rows check and removal
dup_count <- sum(duplicated(wine_raw))
cat("\nExact duplicate rows found:", dup_count, "\n")
wine_clean <- wine_raw[!duplicated(wine_raw), ]
cat("Rows after removing duplicates:", nrow(wine_clean), "\n")
cat("Red unique rows:  ", sum(wine_clean$wine_type == "Red"), "\n")
cat("White unique rows:", sum(wine_clean$wine_type == "White"), "\n")

# 1.4 Domain validity checks (non-negative physicochemical values, pH in [0, 14])
num_cols <- names(wine_clean)[sapply(wine_clean, is.numeric)]
feature_cols <- setdiff(num_cols, "quality")

neg_counts <- sapply(wine_clean[feature_cols], function(x) sum(x < 0))
cat("\nNegative value counts in physicochemical features:\n")
print(neg_counts)
cat("Out-of-range pH (<0 or >14):", sum(wine_clean$pH < 0 | wine_clean$pH > 14), "\n")

# 1.5 Outlier detection (1.5 * IQR rule) - retained as valid chemical extremes
outlier_counts <- sapply(wine_clean[feature_cols], function(x) {
  q <- quantile(x, probs = c(0.25, 0.75))
  iqr <- q[2] - q[1]
  sum(x < (q[1] - 1.5 * iqr) | x > (q[2] + 1.5 * iqr))
})
cat("\nOutlier counts per feature (1.5 * IQR rule, retained):\n")
print(outlier_counts)

# 1.6 Feature Engineering / Transformation
wine_clean$wine_type <- factor(wine_clean$wine_type, levels = c("Red", "White"))
wine_clean$wine_type_num <- ifelse(wine_clean$wine_type == "Red", 1, 0)

# 3-level quality tier
wine_clean$quality_class <- cut(
  wine_clean$quality,
  breaks = c(-Inf, 4, 6, Inf),
  labels = c("Low", "Medium", "High"),
  right = TRUE
)

# Binary quality flag (High >= 7 vs Standard < 7)
wine_clean$high_quality <- factor(
  ifelse(wine_clean$quality >= 7, "High", "Standard"),
  levels = c("Standard", "High")
)

# 1.7 Export cleaned dataset
write.csv(wine_clean, "winequality_combined.csv", row.names = FALSE)
cat("\nSaved cleaned combined dataset to: winequality_combined.csv\n")
cat("Final cleaned dimensions:", nrow(wine_clean), "rows x", ncol(wine_clean), "columns\n")
