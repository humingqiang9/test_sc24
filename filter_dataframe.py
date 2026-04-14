import pandas as pd
import random
import string
import os

def generate_random_filename(length=8):
    """Generate a random filename with .py extension."""
    characters = string.ascii_letters + string.digits
    random_name = ''.join(random.choice(characters) for _ in range(length))
    return f"{random_name}.py"

def filter_dataframe(df, column, condition, value):
    """
    Filter a DataFrame based on a condition.
    
    Parameters:
    - df: pandas DataFrame
    - column: column name to filter on
    - condition: comparison operator ('==', '!=', '>', '<', '>=', '<=', 'contains')
    - value: value to compare against
    
    Returns:
    - filtered DataFrame
    """
    if condition == 'contains':
        return df[df[column].str.contains(value, na=False)]
    elif condition == '==':
        return df[df[column] == value]
    elif condition == '!=':
        return df[df[column] != value]
    elif condition == '>':
        return df[df[column] > value]
    elif condition == '<':
        return df[df[column] < value]
    elif condition == '>=':
        return df[df[column] >= value]
    elif condition == '<=':
        return df[df[column] <= value]
    else:
        raise ValueError(f"Unsupported condition: {condition}")

def save_script_to_random_file(script_content, directory='.'):
    """Save script content to a randomly named .py file."""
    filename = generate_random_filename()
    filepath = os.path.join(directory, filename)
    
    with open(filepath, 'w') as f:
        f.write(script_content)
    
    return filepath

# Example usage
if __name__ == "__main__":
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
        'Age': [25, 30, 35, 40, 45],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
        'Salary': [50000, 60000, 70000, 80000, 90000]
    }
    df = pd.DataFrame(data)
    
    print("Original DataFrame:")
    print(df)
    print()
    
    # Filter the DataFrame (example: Age > 30)
    filtered_df = filter_dataframe(df, 'Age', '>', 30)
    
    print("Filtered DataFrame (Age > 30):")
    print(filtered_df)
    print()
    
    # Create a script content that includes the filtering logic
    script_content = '''import pandas as pd

# Sample data
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve'],
    'Age': [25, 30, 35, 40, 45],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney'],
    'Salary': [50000, 60000, 70000, 80000, 90000]
}

df = pd.DataFrame(data)

# Filter DataFrame: Age > 30
filtered_df = df[df['Age'] > 30]

print("Filtered DataFrame:")
print(filtered_df)
'''
    
    # Save the script to a randomly named .py file
    saved_filepath = save_script_to_random_file(script_content)
    print(f"Script saved to: {saved_filepath}")
