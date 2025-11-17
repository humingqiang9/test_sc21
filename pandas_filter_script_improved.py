import pandas as pd
import random
import string
import pickle

# Create a sample DataFrame
data = {
    'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eva', 'Frank', 'Grace', 'Henry'],
    'Age': [25, 30, 35, 28, 22, 40, 33, 27],
    'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
    'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
}

df = pd.DataFrame(data)

print("Original DataFrame:")
print(df)

# Filter the DataFrame (e.g., people older than 28)
filtered_df = df[df['Age'] > 28]

print("\nFiltered DataFrame (Age > 28):")
print(filtered_df)

# Generate a random filename
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.py'

# Save the filtered DataFrame to the randomly named .py file using proper serialization
with open(random_filename, 'w') as f:
    f.write("# Filtered DataFrame saved to this file\n\n")
    f.write("import pandas as pd\nimport io\n\n")
    # Convert DataFrame to a format that can be reconstructed
    f.write('filtered_data_str = """')
    f.write(filtered_df.to_csv())
    f.write('"""\n\n')
    f.write("# Convert CSV string back to DataFrame\n")
    f.write("filtered_df = pd.read_csv(io.StringIO(filtered_data_str), index_col=0)\n")

print(f"\nFiltered DataFrame saved to {random_filename}")