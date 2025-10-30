import random
import string
import os

# Read the content of the original PyMongo script
with open('/workspace/pymongo_script.py', 'r') as original_file:
    script_content = original_file.read()

# Generate a random filename with .py extension
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
random_filepath = os.path.join('/workspace', random_filename)

# Write the content to the new randomly named file
with open(random_filepath, 'w') as new_file:
    new_file.write(script_content)

print(f"PyMongo script saved to: {random_filepath}")