# R script to load a CSV file and print summary statistics

# Load the CSV file
# Note: Replace 'your_file.csv' with the actual path to your CSV file
data <- read.csv("your_file.csv")

# Print the structure of the data
str(data)

# Print summary statistics
summary(data)

# Print first few rows
head(data)

# Print dimensions of the dataset
dim(data)