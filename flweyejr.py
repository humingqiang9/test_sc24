from pymongo import MongoClient
import random
import string

# Connect to MongoDB (default localhost)
client = MongoClient("mongodb://localhost:27017/")

# Select database and collection
db = client["example_db"]
collection = db["example_collection"]

# Create a random document
document = {
    "name": "Sample Document",
    "random_id": ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)),
    "value": random.randint(1, 1000),
    "status": "inserted"
}

# Insert the document
result = collection.insert_one(document)

# Print the result
print(f"Document inserted with _id: {result.inserted_id}")
