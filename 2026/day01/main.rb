# frozen_string_literal: true

require_relative 'inventory'

inventory = Inventory.new

puts "Most common multiplied: #{inventory.common_ids.reduce(:*)}"
puts "Least common multiplied: #{inventory.common_ids(frequency: :least).reduce(:*)}"

# Most common multiplied: 239018234
# Least common multiplied: 136246968
