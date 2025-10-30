import tensorflow as tf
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
