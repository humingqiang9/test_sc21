proc printMultiplicationTable(n: int) =
  ## Prints an n x n multiplication table
  # Print header row
  stdout.write("   ")
  for i in 1..n:
    stdout.write align($i, 4)
  stdout.write("\n")
  
  # Print separator line
  stdout.write("   ")
  for i in 1..n:
    stdout.write("----")
  stdout.write("\n")
  
  # Print table rows
  for i in 1..n:
    stdout.write align($i, 2) & "|"
    for j in 1..n:
      stdout.write align($(i * j), 4)
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)