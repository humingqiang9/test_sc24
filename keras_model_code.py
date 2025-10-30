import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Example: 5 input features, 10 neurons
])

# Display model summary
model.summary()

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
print(f"Model saved to: {random_name}")