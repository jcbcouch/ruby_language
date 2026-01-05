#!/usr/bin/env ruby

# ===== CREATING ARRAYS =====
puts "=== Creating Arrays ==="

# Empty array
empty_array = []
puts "Empty array: #{empty_array.inspect}"

# Array with elements
fruits = ["apple", "banana", "orange"]
puts "Fruits array: #{fruits.inspect}"

# Array with different data types
mixed = ["hello", 42, true, 3.14, nil]
puts "Mixed array: #{mixed.inspect}"

# Using Array.new
numbers = Array.new(5, 0)
puts "Array.new(5, 0): #{numbers.inspect}"

# Range to array
range_array = (1..5).to_a
puts "Range to array: #{range_array.inspect}"

# Array constructor
constructor_array = Array([1, 2, 3])
puts "Array constructor: #{constructor_array.inspect}"
puts

# ===== ACCESSING ELEMENTS =====
puts "=== Accessing Elements ==="

colors = ["red", "green", "blue", "yellow", "purple"]

puts "Original array: #{colors.inspect}"
puts "First element: #{colors[0]}"
puts "Last element: #{colors[-1]}"
puts "Second element: #{colors[1]}"
puts "Second to last: #{colors[-2]}"
puts "Range access: #{colors[1..3].inspect}"
puts "First 3 elements: #{colors.first(3).inspect}"
puts "Last 2 elements: #{colors.last(2).inspect}"
puts

# ===== MODIFYING ARRAYS =====
puts "=== Modifying Arrays ==="

pets = ["cat", "dog"]
puts "Original: #{pets.inspect}"

# Adding elements
pets << "fish"
puts "After << 'fish': #{pets.inspect}"

pets.push("hamster")
puts "After push('hamster'): #{pets.inspect}"

pets.unshift("bird")
puts "After unshift('bird'): #{pets.inspect}"

# Removing elements
removed = pets.pop
puts "After pop (removed #{removed}): #{pets.inspect}"

removed = pets.shift
puts "After shift (removed #{removed}): #{pets.inspect}"

pets.delete("dog")
puts "After delete('dog'): #{pets.inspect}"

pets.delete_at(0)
puts "After delete_at(0): #{pets.inspect}"
puts

# ===== ARRAY METHODS =====
puts "=== Common Array Methods ==="

numbers = [3, 1, 4, 1, 5, 9, 2, 6]
puts "Original numbers: #{numbers.inspect}"

puts "Length: #{numbers.length}"
puts "Size: #{numbers.size}"
puts "Empty?: #{numbers.empty?}"
puts "Include 4?: #{numbers.include?(4)}"
puts "Index of 9: #{numbers.index(9)}"
puts "Count of 1s: #{numbers.count(1)}"
puts "First element: #{numbers.first}"
puts "Last element: #{numbers.last}"
puts "Sample: #{numbers.sample(3).inspect}"

# Sorting
puts "Sorted: #{numbers.sort.inspect}"
puts "Reverse: #{numbers.reverse.inspect}"
puts "Unique: #{numbers.uniq.inspect}"
puts

# ===== ITERATING ARRAYS =====
puts "=== Iterating Arrays ==="

words = ["hello", "world", "ruby", "programming"]

puts "Using each:"
words.each do |word|
  puts "  #{word.upcase}"
end

puts "Using map (returns new array):"
uppercase_words = words.map { |word| word.upcase }
puts "  #{uppercase_words.inspect}"

puts "Using select (filtering):"
long_words = words.select { |word| word.length > 4 }
puts "  #{long_words.inspect}"

puts "Using reject (opposite of select):"
short_words = words.reject { |word| word.length > 4 }
puts "  #{short_words.inspect}"

puts "Using find (first match):"
found = words.find { |word| word.include?('r') }
puts "  First word with 'r': #{found}"

puts "Using all? (all elements match):"
puts "  All words longer than 2 chars? #{words.all? { |w| w.length > 2 }}"

puts "Using any? (any element matches):"
puts "  Any word with 'z'? #{words.any? { |w| w.include?('z') }}"
puts

# ===== ARRAY OPERATIONS =====
puts "=== Array Operations ==="

array1 = [1, 2, 3]
array2 = [3, 4, 5]

puts "Array 1: #{array1.inspect}"
puts "Array 2: #{array2.inspect}"

puts "Concatenation (+): #{(array1 + array2).inspect}"
puts "Union (|): #{(array1 | array2).inspect}"
puts "Intersection (&): #{(array1 & array2).inspect}"
puts "Difference (-): #{(array2 - array1).inspect}"

# Flattening nested arrays
nested = [[1, 2], [3, 4], [5, 6]]
puts "Nested: #{nested.inspect}"
puts "Flattened: #{nested.flatten.inspect}"

# Joining to string
joined = ["a", "b", "c"].join("-")
puts "Joined with '-': #{joined}"

# Splitting string to array
split = "hello world ruby".split(" ")
puts "Split string: #{split.inspect}"
puts

# ===== USEFUL ARRAY TRICKS =====
puts "=== Useful Array Tricks ==="

# Creating number sequences
sequence = (1..10).to_a
puts "1 to 10: #{sequence.inspect}"

# Array of repeated values
repeated = Array.new(5, "hello")
puts "Repeated: #{repeated.inspect}"

# Array with default values using block
counters = Array.new(5) { |i| i + 1 }
puts "Counters: #{counters.inspect}"

# Checking if array contains any elements
puts "Array with nil: #{[nil, nil, nil].any?}"
puts "Array with values: #{[1, 2, 3].any?}"

# Compact (removes nil values)
with_nils = [1, nil, 2, nil, 3]
puts "With nils: #{with_nils.inspect}"
puts "Compacted: #{with_nils.compact.inspect}"

# Sum and product
puts "Sum of [1,2,3,4]: #{[1, 2, 3, 4].sum}"
puts "Product: #{[1, 2, 3, 4].inject(:*)}"
puts

puts "=== Array Performance Tips ==="
large_array = Array.new(1000) { |i| i }

# Fast way to check if not empty
puts "Fast not empty check: #{large_array.any?}"

# Fast way to get last element
puts "Fast last element: #{large_array[-1]}"

# Using bsearch for sorted arrays
sorted = (1..1000).to_a
found = sorted.bsearch { |x| x > 500 }
puts "Binary search for > 500: #{found}"