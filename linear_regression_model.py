import tensorflow as tf
import numpy as np
import matplotlib.pyplot as plt
from sklearn.model_selection import train_test_split

def create_linear_regression_model(input_dim):
    """
    Creates a simple linear regression model using TensorFlow
    """
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(input_dim,), activation='linear')
    ])
    
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    return model

def generate_sample_data(n_samples=1000, n_features=1, noise=0.1):
    """
    Generate sample data for linear regression
    """
    X = np.random.randn(n_samples, n_features)
    # Create a linear relationship: y = 2*x + 1 + noise
    y = 2 * X + 1 + np.random.randn(n_samples, 1) * noise
    
    return X, y

def main():
    print("Building a simple linear regression model with TensorFlow...")
    
    # Generate sample data
    X, y = generate_sample_data(n_samples=1000, n_features=1)
    
    # Split the data into training and testing sets
    X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.2, random_state=42)
    
    # Create the model
    model = create_linear_regression_model(input_dim=1)
    
    # Display model summary
    print("\nModel Summary:")
    model.summary()
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(
        X_train, y_train,
        epochs=100,
        batch_size=32,
        validation_split=0.2,
        verbose=1
    )
    
    # Evaluate the model
    print("\nEvaluating the model...")
    test_loss, test_mae = model.evaluate(X_test, y_test, verbose=0)
    print(f"Test Loss (MSE): {test_loss:.4f}")
    print(f"Test MAE: {test_mae:.4f}")
    
    # Make predictions
    predictions = model.predict(X_test)
    
    # Plot the results
    plt.figure(figsize=(12, 4))
    
    # Plot training history
    plt.subplot(1, 2, 1)
    plt.plot(history.history['loss'], label='Training Loss')
    plt.plot(history.history['val_loss'], label='Validation Loss')
    plt.title('Model Loss Over Epochs')
    plt.xlabel('Epoch')
    plt.ylabel('Loss')
    plt.legend()
    
    # Plot predictions vs actual
    plt.subplot(1, 2, 2)
    plt.scatter(X_test, y_test, alpha=0.5, label='Actual')
    plt.scatter(X_test, predictions, alpha=0.5, label='Predicted')
    plt.title('Actual vs Predicted Values')
    plt.xlabel('X')
    plt.ylabel('y')
    plt.legend()
    
    plt.tight_layout()
    plt.show()
    
    print("\nModel training and evaluation completed successfully!")
    
    # Print the learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"\nLearned weight: {weights[0][0]:.4f}")
    print(f"Learned bias: {bias[0]:.4f}")

if __name__ == "__main__":
    main()