# R script to create a scatter plot and save it with a random filename

# Generate random data
set.seed(123)  # For reproducible results
x <- rnorm(100)
y <- 2*x + rnorm(100, sd=0.5)  # Linear relationship with some noise

# Create a scatter plot
plot(x, y, 
     main="Scatter Plot", 
     xlab="X Values", 
     ylab="Y Values",
     pch=19,  # Solid circles
     col="blue")

# Add a trend line
abline(lm(y~x), col="red", lwd=2)

# Generate a random filename
random_name <- paste0("scatter_plot_", sample(1000:9999, 1), ".png")

# Save the plot
png(random_name, width=800, height=600)
plot(x, y, 
     main="Scatter Plot", 
     xlab="X Values", 
     ylab="Y Values",
     pch=19,  # Solid circles
     col="blue")
abline(lm(y~x), col="red", lwd=2)
dev.off()

cat("Scatter plot saved as:", random_name, "\n")