import random

# Simulating the F# pipeline processing with Python
def process_data(data):
    # Apply transformations similar to the F# pipeline:
    # 1. Map: double each element
    doubled = [x * 2 for x in data]
    # 2. Filter: keep only elements > 10
    filtered = [x for x in doubled if x > 10]
    # 3. Sort
    sorted_data = sorted(filtered)
    # 4. Reverse
    result = list(reversed(sorted_data))
    return result

# Function to save data to a file with random name (similar to F# version)
def save_to_file_with_random_name(processed_data):
    random_number = random.randint(10000, 99999)
    random_filename = f"output_{random_number}.txt"
    
    with open(random_filename, 'w') as f:
        for item in processed_data:
            f.write(f"{item}\n")
    
    print(f"Data saved to file: {random_filename}")
    return random_filename

# Example usage (matching the F# example)
original_data = [1, 3, 5, 7, 9, 11, 13, 15, 17, 19]
processed_data = process_data(original_data)

print("Original data:", original_data)
print("Processed data:", processed_data)

filename = save_to_file_with_random_name(processed_data)
print(f"File created: {filename}")

# Show the content of the created file
print("\nContent of the created file:")
with open(filename, 'r') as f:
    print(f.read())