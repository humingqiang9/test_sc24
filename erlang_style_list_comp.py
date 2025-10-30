import random
import string
from datetime import datetime

def generate_random_filename():
    """Generate a random filename with timestamp and random characters"""
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    random_chars = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"sequence_{timestamp}_{random_chars}.txt"

def erlang_style_list_comprehension():
    """Simulate Erlang list comprehension to generate a sequence"""
    # This mimics Erlang's [X * 2 || X <- lists:seq(1, 10)] 
    # which creates doubles of numbers from 1 to 10
    sequence = [x * 2 for x in range(1, 11)]
    
    # Generate a random filename
    filename = generate_random_filename()
    
    # Write the sequence to the file
    with open(filename, 'w') as f:
        f.write(f"Generated sequence: {sequence}\n")
        f.write(f"In Erlang, this would be generated with: [X * 2 || X <- lists:seq(1, 10)]\n")
    
    print(f"Generated sequence {sequence} and saved to {filename}")
    return filename

if __name__ == "__main__":
    erlang_style_list_comprehension()