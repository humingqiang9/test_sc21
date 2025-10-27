import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 22, 33],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: People older than 25 and salary greater than 50000
filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 50000)]

print("Original DataFrame:")
print(df)
print("\nFiltered DataFrame (Age > 25 and Salary > 50000):")
print(filtered_df)

# Generate a random filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

# Save this script to the randomly named file
with open(random_filename, 'w') as f:
    f.write('''import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 22, 33],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: People older than 25 and salary greater than 50000
filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 50000)]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 25 and Salary > 50000):")
print(filtered_df)

# Generate a random filename
random_filename = 'script_' + ''.join(random.choices(string.ascii_lowercase + string.digits, k=8)) + '.py'

print(f"Script saved to: {random_filename}")

# Write the script content to the file
script_content = """import pandas as pd
import random
import string

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank'],
    'Age': [25, 30, 35, 28, 22, 33],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 65000]
}

df = pd.DataFrame(data)

# Filter the DataFrame: People older than 25 and salary greater than 50000
filtered_df = df[(df['Age'] > 25) & (df['Salary'] > 50000)]

print("Original DataFrame:")
print(df)
print("\\nFiltered DataFrame (Age > 25 and Salary > 50000):")
print(filtered_df)
"""

with open(random_filename, 'w') as f:
    f.write(script_content)
''')

print(f"Script saved to: {random_filename}")