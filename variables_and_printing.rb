#!/usr/bin/env ruby

# ===== LOCAL VARIABLES =====
# Local variables start with lowercase letters or underscores
name = "Alice"
age = 25
height = 5.7
is_student = true

puts "=== Local Variables ==="
puts "Name: #{name}"
puts "Age: #{age}"
puts "Height: #{height}"
puts "Is student: #{is_student}"
puts

# ===== INSTANCE VARIABLES =====
# Instance variables start with @ and belong to an object
class Person
  def initialize(name, age)
    @name = name  # instance variable
    @age = age    # instance variable
  end
  
  def display_info
    puts "=== Instance Variables ==="
    puts "Person name: #{@name}"
    puts "Person age: #{@age}"
    puts
  end
end

person = Person.new("Bob", 30)
person.display_info

# ===== CLASS VARIABLES =====
# Class variables start with @@ and are shared by all instances
class Counter
  @@count = 0  # class variable
  
  def initialize
    @@count += 1
  end
  
  def self.display_count
    puts "=== Class Variables ==="
    puts "Total objects created: #{@@count}"
    puts
  end
end

counter1 = Counter.new
counter2 = Counter.new
Counter.display_count

# ===== GLOBAL VARIABLES =====
# Global variables start with $ and are accessible anywhere
$global_var = "I'm global!"

def show_global
  puts "=== Global Variables ==="
  puts "Global variable: #{$global_var}"
  puts
end

show_global

# ===== CONSTANTS =====
# Constants start with uppercase letters
PI = 3.14159
MAX_USERS = 100

puts "=== Constants ==="
puts "PI value: #{PI}"
puts "Max users: #{MAX_USERS}"
puts

# ===== DIFFERENT PRINTING METHODS =====
message = "Hello, Ruby!"

puts "=== Different Printing Methods ==="
puts "1. puts - adds newline after printing"
puts message

print "2. print - no newline: "
print message
print "\n"

p "3. p - shows object representation: #{message}"

printf "4. printf - formatted output: %s\n", message

puts
puts "=== String Interpolation Methods ==="
city = "Paris"
country = "France"

puts "Double quotes with interpolation: #{city} is in #{country}"
puts 'Single quotes no interpolation: #{city} is in #{country}'
puts "Using format: %s is in %s" % [city, country]

puts
puts "=== Variable Type Checking ==="
puts "name.class: #{name.class}"
puts "age.class: #{age.class}"
puts "height.class: #{height.class}"
puts "is_student.class: #{is_student.class}"

puts
puts "=== Special Variables ==="
puts "Current program: #{$0}"
puts "Command line args: #{$ARGV.inspect}"
puts "Ruby version: #{RUBY_VERSION}"