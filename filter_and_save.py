import pandas as pd
import random
import string
import os

def filter_and_save_dataframe():
    # Create a sample DataFrame
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 45, 33, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }
    
    df = pd.DataFrame(data)
    
    # Filter the DataFrame (e.g., people older than 28)
    filtered_df = df[df['Age'] > 28]
    
    print("Original DataFrame:")
    print(df)
    print("\nFiltered DataFrame (Age > 28):")
    print(filtered_df)
    
    # Generate a random filename
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    
    # Write the filtered DataFrame to the randomly named Python file
    with open(random_filename, 'w') as f:
        f.write("# This file contains a filtered DataFrame\n")
        f.write("import pandas as pd\n\n")
        f.write("# Filtered DataFrame (Age > 28)\n")
        f.write(f"filtered_data = {filtered_df.to_dict(orient='records')}\n")
        f.write(f"df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"\nFiltered DataFrame saved to: {random_filename}")
    print(f"File contents:")
    with open(random_filename, 'r') as f:
        print(f.read())

if __name__ == "__main__":
    filter_and_save_dataframe()