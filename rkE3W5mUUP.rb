#!/usr/bin/env ruby

# 定义一个数组
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# 使用each块遍历数组并打印每个元素
puts "遍历数组并打印元素："
array.each do |element|
  puts element
end

# 使用另一种方式：使用块参数遍历数组
puts "\n使用map块遍历数组："
array.map { |element| puts "元素: #{element}" }

# 创建一个更复杂的例子，展示块的灵活性
puts "\n使用select和block过滤数字："
numbers = array.select { |element| element.is_a?(Numeric) }
numbers.each { |num| puts "数字: #{num}" }