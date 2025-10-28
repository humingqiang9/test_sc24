#!/usr/bin/env python3
"""
A Python script that uses the Requests library to call a REST API
and save the response to a file.
"""

import requests
import json
import random
import string

def call_rest_api(url):
    """
    Call a REST API and return the response
    """
    try:
        response = requests.get(url)
        response.raise_for_status()  # Raises an HTTPError for bad responses
        return response.json()
    except requests.exceptions.RequestException as e:
        print(f"Error occurred while calling the API: {e}")
        return None

def generate_random_filename(extension=".py"):
    """
    Generate a random filename with the given extension
    """
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_string}{extension}"

def save_data_to_file(data, filename):
    """
    Save data to a file
    """
    try:
        with open(filename, 'w') as file:
            json.dump(data, file, indent=2)
        print(f"Data successfully saved to {filename}")
    except IOError as e:
        print(f"Error occurred while saving the file: {e}")

def main():
    # Example API endpoint (JSONPlaceholder is a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    print("Calling REST API...")
    api_data = call_rest_api(api_url)
    
    if api_data:
        # Generate a random filename with .py extension
        random_filename = generate_random_filename(".py")
        
        print(f"Saving API response to randomly named file: {random_filename}")
        save_data_to_file(api_data, random_filename)
        
        print("Script completed successfully!")
    else:
        print("Failed to retrieve data from the API")

if __name__ == "__main__":
    main()