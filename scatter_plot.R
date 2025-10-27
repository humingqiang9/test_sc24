# Generate random data for the scatter plot
set.seed(42)  # For reproducible results
n_points <- 100
x <- rnorm(n_points)
y <- rnorm(n_points)

# Create the scatter plot
plot(x, y, 
     main="Scatter Plot", 
     xlab="X values", 
     ylab="Y values", 
     pch=19,  # Solid circles
     col="darkblue",
     alpha=0.7)

# Add grid
grid(col="lightgray", lty="dotted")

# Generate a random filename
random_name <- paste0(sample(c(letters, LETTERS, 0:9), 10, replace=TRUE), collapse="") 
file_path <- paste0("/workspace/", random_name, ".png")

# Save the plot to the file with the random name
png(filename=file_path, width=800, height=600)
plot(x, y, 
     main="Scatter Plot", 
     xlab="X values", 
     ylab="Y values", 
     pch=19, 
     col="darkblue",
     alpha=0.7)
grid(col="lightgray", lty="dotted")
dev.off()

cat("Scatter plot saved to", file_path, "\n")