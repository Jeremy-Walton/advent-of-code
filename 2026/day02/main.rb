# frozen_string_literal: true

require_relative 'robot'

robot = Robot.new

puts "Distance Traveled: #{robot.distance_traveled}"
puts "Optimized Distance Traveled: #{robot.distance_traveled(robot.optimized_instructions)}"

# Distance Traveled: 3341
# Optimized Distance Traveled:
