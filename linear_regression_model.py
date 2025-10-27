import tensorflow as tf
import numpy as np
import random
import os

# Set random seed for reproducibility
seed = 42
tf.random.set_seed(seed)
np.random.seed(seed)
random.seed(seed)

# Generate synthetic data for linear regression
num_samples = 1000
X = np.random.randn(num_samples, 1).astype(np.float32)
true_weights = 2.5
true_bias = 0.5
noise = 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
y = true_weights * X + true_bias + noise

# Create the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(
    optimizer='adam',
    loss='mean_squared_error',
    metrics=['mae']
)

# Display model architecture
model.summary()

# Train the model
print("Training the model...")
history = model.fit(
    X, y,
    epochs=100,
    batch_size=32,
    validation_split=0.2,
    verbose=1
)

# Evaluate the model
print("\nEvaluating the model...")
loss, mae = model.evaluate(X, y, verbose=0)
print(f"Final loss: {loss:.4f}")
print(f"Mean Absolute Error: {mae:.4f}")

# Test the model with new data
print("\nTesting the model with new data...")
test_X = np.array([[0.0], [1.0], [2.0], [-1.0]], dtype=np.float32)
predictions = model.predict(test_X)
print("Input values:", test_X.flatten())
print("Predicted values:", predictions.flatten())

# Print the learned weights
learned_weights, learned_bias = model.layers[0].get_weights()
print(f"\nLearned weight: {learned_weights[0][0]:.4f} (true: {true_weights})")
print(f"Learned bias: {learned_bias[0]:.4f} (true: {true_bias})")

print("\nLinear regression model completed successfully!")