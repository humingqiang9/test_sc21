import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers

# Create a model with one dense layer
model = keras.Sequential([
    layers.Dense(32, activation='relu', input_shape=(784,))  # Single dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Show the model architecture
model.summary()

print("Model with single dense layer created!")