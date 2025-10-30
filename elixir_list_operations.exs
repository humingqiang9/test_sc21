# Create a list in Elixir and perform filtering and mapping operations
# Then save the results to a file with a random name

# Define a sample list
original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers
filtered_list = Enum.filter(original_list, fn x -> rem(x, 2) == 0 end)

# Map the filtered list to square each number
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Create a random filename
random_filename = "result_#{:rand.uniform(10000)}.txt"

# Prepare content to save
content = """
Original list: #{inspect(original_list)}
Filtered list (even numbers only): #{inspect(filtered_list)}
Mapped list (squares of even numbers): #{inspect(mapped_list)}
"""

# Write the results to the file
File.write!(random_filename, content)

IO.puts("Results saved to #{random_filename}")
IO.inspect(original_list, label: "Original list")
IO.inspect(filtered_list, label: "Filtered list (even numbers)")
IO.inspect(mapped_list, label: "Mapped list (squares of even numbers)")