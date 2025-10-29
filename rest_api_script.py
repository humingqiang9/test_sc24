import requests
import json
import random
import string

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"{random_name}.py"

def call_rest_api_and_save():
    """Call a REST API and save the response to a randomly named .py file"""
    # Example API - JSONPlaceholder (a free testing API)
    api_url = "https://jsonplaceholder.typicode.com/posts/1"
    
    try:
        # Make the API request
        response = requests.get(api_url)
        response.raise_for_status()  # Raise an exception for bad status codes
        
        # Get the API response data
        data = response.json()
        
        # Generate a random filename
        random_filename = generate_random_filename()
        
        # Create content for the file
        file_content = f'''# API Response Data
# Retrieved from: {api_url}
# Timestamp: {data.get("id", "N/A")}

api_response = {json.dumps(data, indent=2)}

# Example of how to use the data
print("API Response Data:")
print(api_response)
'''
        
        # Write the content to the randomly named file
        with open(random_filename, 'w', encoding='utf-8') as file:
            file.write(file_content)
        
        print(f"API response saved to: {random_filename}")
        print(f"Response data: {data}")
        
        return random_filename
        
    except requests.exceptions.RequestException as e:
        print(f"Error making API request: {e}")
        return None
    except Exception as e:
        print(f"Error: {e}")
        return None

if __name__ == "__main__":
    call_rest_api_and_save()