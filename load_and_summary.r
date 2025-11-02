# Load CSV file and print summary statistics
# Read the CSV file (assuming it's in the current working directory)
# Replace 'data.csv' with the actual name of your CSV file
data <- read.csv("data.csv")

# Print the structure of the data
print("Data Structure:")
str(data)

# Print summary statistics
print("Summary Statistics:")
summary(data)