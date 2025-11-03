import pandas as pd
import random
import string
import os

def generate_random_filename(extension=".py"):
    """Generate a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}{extension}"

def create_and_filter_dataframe():
    """Create a sample DataFrame, filter it, and save the code to a random .py file."""
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve', 'Frank'],
        'Age': [25, 30, 35, 28, 32, 27],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
        'Salary': [50000, 60000, 70000, 55000, 65000, 58000]
    }
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 28)
    filtered_df = df[df['Age'] > 28]
    
    # Generate a random filename
    random_filename = generate_random_filename()
    
    # Create the content to save
    script_content = f'''# Generated DataFrame filtering script
import pandas as pd

# Sample data
data = {data}
df = pd.DataFrame(data)

# Filter the DataFrame (Age > 28)
filtered_df = df[df['Age'] > 28]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 28):")
print(filtered_df)
'''
    
    # Write the content to the randomly named file
    with open(random_filename, 'w') as file:
        file.write(script_content)
    
    print(f"DataFrame filtering script saved to: {random_filename}")
    print(f"Filtered DataFrame (Age > 28):")
    print(filtered_df)
    
    return random_filename

# Run the function
if __name__ == "__main__":
    create_and_filter_dataframe()