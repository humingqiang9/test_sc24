# Julia script for basic array operations

# Define a sample array
arr = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

println("Original array: ", arr)

# Calculate the sum of the array
array_sum = sum(arr)
println("Sum of array elements: ", array_sum)

# Calculate the mean of the array
array_mean = mean(arr)
println("Mean of array elements: ", array_mean)

# Additional array operations
array_length = length(arr)
println("Length of array: ", array_length)

array_maximum = maximum(arr)
println("Maximum value in array: ", array_maximum)

array_minimum = minimum(arr)
println("Minimum value in array: ", array_minimum)

# Create another array with random numbers for additional operations
using Random
random_arr = rand(1:100, 5)
println("Random array: ", random_arr)

# Sum and mean for the random array
println("Sum of random array: ", sum(random_arr))
println("Mean of random array: ", mean(random_arr))