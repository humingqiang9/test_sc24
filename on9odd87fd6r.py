import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for linear regression
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    # Linear relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)
    return X, y

# Build the model
def create_model():
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    return model

# Main execution
if __name__ == "__main__":
    # Generate data
    X_train, y_train = generate_data(1000)
    X_test, y_test = generate_data(200)
    
    # Create the model
    model = create_model()
    
    # Compile the model
    model.compile(optimizer='adam',
                  loss='mean_squared_error',
                  metrics=['mae'])
    
    # Print model summary
    print("Model Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(X_train, y_train, 
                        epochs=50, 
                        batch_size=32, 
                        validation_split=0.2,
                        verbose=1)
    
    # Evaluate the model
    print("\nEvaluating the model...")
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss}")
    print(f"Test MAE: {test_mae}")
    
    # Make predictions
    sample_predictions = model.predict(X_test[:5])
    print(f"\nFirst 5 predictions: {sample_predictions.flatten()}")
    print(f"Actual values: {y_test[:5].flatten()}")
    
    # Generate a random filename for this script
    random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'
    print(f"\nThis script is saved as: linear_regression_model.py")
    print(f"A randomly named version would be saved as: {random_filename}")