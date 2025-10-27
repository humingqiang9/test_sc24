import matplotlib.pyplot as plt
import numpy as np
import random
import string
import os

# Generate random data for the scatter plot
n_points = 100
x = np.random.randn(n_points)
y = np.random.randn(n_points)

# Create the scatter plot
plt.figure(figsize=(8, 6))
plt.scatter(x, y, alpha=0.7)
plt.title('Scatter Plot')
plt.xlabel('X values')
plt.ylabel('Y values')
plt.grid(True, linestyle='--', alpha=0.6)

# Generate a random filename
random_name = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.png'
file_path = os.path.join('/workspace', random_name)

# Save the plot to the file with the random name
plt.savefig(file_path)
plt.close()

print(f"Scatter plot saved to {file_path}")