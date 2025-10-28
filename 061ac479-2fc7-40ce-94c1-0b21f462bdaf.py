import redis
import uuid

# Connect to Redis (assuming Redis is running on localhost:6379)
try:
    r = redis.Redis(host='localhost', port=6379, db=0, decode_responses=True)
    
    # Generate a random key-value pair
    key = f"random_key_{str(uuid.uuid4())}"
    value = f"random_value_{str(uuid.uuid4())}"
    
    # Set the key-value in Redis
    r.set(key, value)
    
    print(f"Successfully set key '{key}' with value '{value}' in Redis")
    
    # Verify the value was set
    retrieved_value = r.get(key)
    print(f"Retrieved value for key '{key}': {retrieved_value}")
    
except redis.ConnectionError:
    print("Could not connect to Redis. Please make sure Redis is running.")
except Exception as e:
    print(f"An error occurred: {e}")