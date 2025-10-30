# Python script to create a scatter plot and save it with a random filename

import matplotlib
matplotlib.use('Agg')  # Use non-interactive backend
import matplotlib.pyplot as plt
import numpy as np
import random
import string

# Generate some sample data
np.random.seed(123)  # For reproducible random results
x = np.random.randn(100)
y = 2 * x + np.random.randn(100) * 0.5  # y is related to x with some noise

# Create a scatter plot
plt.figure(figsize=(10, 8))
plt.scatter(x, y, alpha=0.6, color='blue')
plt.xlabel('X Values')
plt.ylabel('Y Values')
plt.title('Scatter Plot Example')

# Add a regression line
z = np.polyfit(x, y, 1)
p = np.poly1d(z)
plt.plot(x, p(x), "r--", linewidth=2)

# Generate a random filename
random_name = 'scatter_plot_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.png'

# Save the plot
plt.savefig(random_name, dpi=300, bbox_inches='tight')
plt.close()

print(f"Scatter plot saved as: {random_name}")