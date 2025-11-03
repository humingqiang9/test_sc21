# Create a list in Elixir and perform filtering and mapping operations
# Generate a random filename and save the results

# Create an original list
original_list = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers
filtered_list = Enum.filter(original_list, fn x -> rem(x, 2) == 0 end)

# Map the filtered list to square each number
mapped_list = Enum.map(filtered_list, fn x -> x * x end)

# Generate a random filename
random_filename = 
  10
  |> :crypto.strong_rand_bytes()
  |> Base.encode16()
  |> String.downcase()
  |> Kernel.<>(".txt")

# Prepare content to save
content = """
Original List: #{inspect(original_list)}
Filtered List (even numbers only): #{inspect(filtered_list)}
Mapped List (squares of even numbers): #{inspect(mapped_list)}
"""

# Write the results to the file with random name
File.write!(random_filename, content)

IO.puts("Results saved to: #{random_filename}")
IO.inspect(original_list, label: "Original List")
IO.inspect(filtered_list, label: "Filtered List (even numbers)")
IO.inspect(mapped_list, label: "Mapped List (squares of even numbers)")