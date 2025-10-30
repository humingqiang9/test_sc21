# Load a CSV file and print summary statistics

# Load the CSV file
# Replace 'your_file.csv' with the path to your actual CSV file
data <- read.csv("your_file.csv")

# Print summary statistics
print(summary(data))

# Optionally, you can also print the structure of the data
print(str(data))

# And the first few rows
print(head(data))