#!/usr/bin/env python3
"""
A Python script that connects to Redis and sets a key-value pair.
"""

import redis
import random
import string

def generate_random_key():
    """Generate a random key name."""
    return ''.join(random.choices(string.ascii_letters + string.digits, k=10))

def set_redis_key_value(host='localhost', port=6379, db=0):
    """
    Connect to Redis and set a key-value pair.
    
    Args:
        host (str): Redis server host
        port (int): Redis server port
        db (int): Redis database number
    """
    try:
        # Connect to Redis
        r = redis.Redis(host=host, port=port, db=db, decode_responses=True)
        
        # Generate a random key and value
        random_key = generate_random_key()
        random_value = "Hello, Redis!"
        
        # Set the key-value pair in Redis
        result = r.set(random_key, random_value)
        
        print(f"Set key '{random_key}' with value '{random_value}' in Redis")
        print(f"Operation successful: {result}")
        
        # Verify the value was set
        retrieved_value = r.get(random_key)
        print(f"Retrieved value for key '{random_key}': {retrieved_value}")
        
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Error: Could not connect to Redis server. Please make sure Redis is running.")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    print("Connecting to Redis and setting a key-value pair...")
    set_redis_key_value()