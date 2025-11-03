#!/usr/bin/env python3
"""
A Python script that sets a key-value pair in Redis.
"""

import redis
import random
import string

def generate_random_key():
    """Generate a random key name."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def main():
    # Connect to Redis (assumes Redis is running on localhost:6379)
    try:
        r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
        r.ping()  # Test connection
        print("Connected to Redis successfully!")
    except redis.ConnectionError:
        print("Could not connect to Redis. Please make sure Redis is running.")
        return

    # Generate a random key and set a value
    random_key = generate_random_key()
    value = "Hello, Redis!"
    
    # Set the key-value pair in Redis
    r.set(random_key, value)
    
    print(f"Set key '{random_key}' with value '{value}' in Redis")
    
    # Verify the value was set
    retrieved_value = r.get(random_key)
    print(f"Retrieved value for key '{random_key}': {retrieved_value}")

if __name__ == "__main__":
    main()