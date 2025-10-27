import pandas as pd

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
