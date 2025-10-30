import random
import string

def factorial(n):
    """
    Calculate the factorial of a number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

def save_factorial_function_to_random_file():
    """
    Saves the factorial function definition to a randomly named Python file.
    
    Returns:
        str: The name of the file that was created
    """
    # Generate a random filename
    random_filename = 'factorial_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'
    
    # Define the content to save
    content = '''def factorial(n):
    """
    Calculate the factorial of a number n.
    
    Args:
        n (int): A non-negative integer
    
    Returns:
        int: The factorial of n
    """
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers")
    if n == 0 or n == 1:
        return 1
    result = 1
    for i in range(2, n + 1):
        result *= i
    return result
'''
    
    # Write the content to the random file
    with open(random_filename, 'w') as file:
        file.write(content)
    
    print(f"Factorial function saved to {random_filename}")
    return random_filename

# Example usage
if __name__ == "__main__":
    # Generate and save the factorial function to a random file
    filename = save_factorial_function_to_random_file()
    
    # Also demonstrate the factorial function
    print(f"Example: 5! = {factorial(5)}")
    print(f"Example: 0! = {factorial(0)}")
    print(f"Example: 10! = {factorial(10)}")