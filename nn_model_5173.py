import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(64, activation='tanh', input_shape=(20,))  # Single dense layer with tanh activation
])

# Compile the model
model.compile(
    optimizer='sgd',
    loss='mean_squared_error',
    metrics=['mae']
)

# Print model information
print("Model created successfully!")
model.summary()