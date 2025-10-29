# Method to calculate the factorial of a number
def factorial(n)
  # Handle edge cases
  return 1 if n == 0 || n == 1
  return nil if n < 0  # Factorial is not defined for negative numbers
  
  # Calculate factorial iteratively
  result = 1
  (2..n).each { |i| result *= i }
  result
end

# Alternative recursive implementation
def factorial_recursive(n)
  # Handle edge cases
  return 1 if n == 0 || n == 1
  return nil if n < 0  # Factorial is not defined for negative numbers
  
  # Recursive calculation
  n * factorial_recursive(n - 1)
end

# Example usage:
# puts factorial(5)  # Output: 120
# puts factorial_recursive(5)  # Output: 120