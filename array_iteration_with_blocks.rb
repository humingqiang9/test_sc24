#!/usr/bin/env ruby

# Create an array of sample elements
sample_array = [1, 2, 3, 4, 5, "hello", "world", 3.14]

puts "Original array: #{sample_array}"

puts "\nUsing .each block to iterate through array and print elements:"
sample_array.each do |element|
  puts "Element: #{element}"
end

puts "\nUsing .each_with_index block to iterate with index:"
sample_array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end

puts "\nUsing .map to transform and print elements:"
doubled_numbers = sample_array.select { |item| item.is_a?(Numeric) }.map { |num| num * 2 }
puts "Doubled numbers: #{doubled_numbers}"

puts "\nUsing block with custom operation:"
sample_array.each { |element| puts "Processing: #{element} (Type: #{element.class})" }