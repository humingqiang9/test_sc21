# Load a CSV file and print summary statistics

# Load the CSV file (assuming it's named 'data.csv' in the current directory)
# You can change the filename as needed
data <- read.csv("data.csv")

# Print basic summary statistics
print("Summary Statistics:")
print(summary(data))

# Print structure of the data
print("Data Structure:")
print(str(data))

# Print dimensions of the data
print(paste("Data Dimensions:", dim(data)[1], "rows and", dim(data)[2], "columns"))

# Print column names
print("Column Names:")
print(names(data))

# If the dataset has numeric columns, calculate additional statistics
numeric_cols <- sapply(data, is.numeric)
if(any(numeric_cols)) {
  print("Mean values for numeric columns:")
  print(sapply(data[numeric_cols], mean, na.rm = TRUE))
  
  print("Standard deviations for numeric columns:")
  print(sapply(data[numeric_cols], sd, na.rm = TRUE))
}