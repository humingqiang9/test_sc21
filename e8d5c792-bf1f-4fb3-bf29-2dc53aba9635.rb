# Ruby script to iterate through an array using blocks

# Create an array of sample elements
my_array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts 'Iterating through array using each block:'
my_array.each do |element|
  puts element
end

puts "\nIterating using each_with_index block:"
my_array.each_with_index do |element, index|
  puts "#{index + 1}. #{element}"
end

# Using map to transform elements
puts "\nUsing map to transform elements:"
uppercase_array = my_array.map { |element| element.upcase }
puts uppercase_array