# frozen_string_literal: true

require_relative 'inventory'

inventory = Inventory.new

puts "Most common multiplied: #{inventory.most_common_ids.reduce(:*)}"
puts "Least common multiplied: #{inventory.least_common_ids.reduce(:*)}"
