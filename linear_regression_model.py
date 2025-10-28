import tensorflow as tf
import numpy as np
import random
import string

# Generate random data for demonstration
def generate_data(num_samples=100):
    X = np.random.randn(num_samples, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(num_samples, 1).astype(np.float32)  # y = 2x + 1 + noise
    return X, y

# Generate training data
X_train, y_train = generate_data(1000)

# Build the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error', metrics=['mae'])

# Train the model
print("Training the model...")
history = model.fit(X_train, y_train, epochs=100, verbose=0)

# Evaluate the model
loss, mae = model.evaluate(X_train, y_train, verbose=0)
print(f"Final loss: {loss:.4f}, Final MAE: {mae:.4f}")

# Print model summary
print("\nModel Summary:")
model.summary()

# Get the learned parameters
weights, bias = model.layers[0].get_weights()
print(f"\nLearned weight: {weights[0][0]:.4f}")
print(f"Learned bias: {bias[0]:.4f}")

# Make a prediction
sample_input = np.array([[1.0]], dtype=np.float32)
prediction = model.predict(sample_input, verbose=0)
print(f"\nFor input {sample_input[0][0]}, predicted output: {prediction[0][0]:.4f}")