# R script to load a CSV file and print summary statistics

# Load CSV file (assuming the file is named 'data.csv' in the current directory)
# You can change the filename as needed
data <- read.csv("data.csv")

# Print basic information about the dataset
cat("Dataset dimensions:", dim(data), "\n")
cat("Column names:", names(data), "\n\n")

# Print summary statistics
print(summary(data))

# Additional statistics for numeric columns
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  cat("\nAdditional statistics for numeric columns:\n")
  numeric_data <- data[numeric_cols]
  print(sapply(numeric_data, mean, na.rm = TRUE))
  print(sapply(numeric_data, sd, na.rm = TRUE))
}