#!/usr/bin/env python3
"""
A Python script that sets a key-value pair in Redis.
"""

import redis
import random
import string

def generate_random_key(length=10):
    """Generate a random key name."""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(length))

def set_redis_key_value(host='localhost', port=6379, db=0):
    """Connect to Redis and set a key-value pair."""
    try:
        # Connect to Redis
        r = redis.Redis(host=host, port=port, db=db, decode_responses=True)
        
        # Generate a random key and value
        random_key = generate_random_key()
        random_value = f"Value_{random_key}"
        
        # Set the key-value pair in Redis
        result = r.set(random_key, random_value)
        
        if result:
            print(f"Successfully set key '{random_key}' with value '{random_value}' in Redis")
        else:
            print(f"Failed to set key '{random_key}' in Redis")
            
        return random_key, random_value
        
    except redis.ConnectionError:
        print("Could not connect to Redis server")
        return None, None
    except Exception as e:
        print(f"An error occurred: {e}")
        return None, None

if __name__ == "__main__":
    print("Setting a key-value pair in Redis...")
    key, value = set_redis_key_value()
    if key:
        print(f"Key: {key}, Value: {value}")
    else:
        print("Operation failed.")