import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import random
import string

def create_model():
    """Create a simple Keras model with one dense layer"""
    model = keras.Sequential([
        layers.Dense(10, activation='relu', input_shape=(5,))
    ])
    return model

def generate_random_filename():
    """Generate a random filename with .py extension"""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    return random_name

def save_model_code_to_file(filename):
    """Save the model code to a file"""
    model_code = '''import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # 5 input features, 10 neurons
])

# You can compile the model if needed
# model.compile(optimizer='adam', loss='mse')

# Print model summary
print("Model created successfully!")
model.summary()
'''
    with open(filename, 'w') as f:
        f.write(model_code)

if __name__ == "__main__":
    # Generate random filename
    random_filename = generate_random_filename()
    
    # Save the model code to the randomly named file
    save_model_code_to_file(random_filename)
    
    print(f"Keras model code saved to: {random_filename}")