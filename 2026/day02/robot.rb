# frozen_string_literal: true

require_relative './input'

# Follow the waypoints
class Robot
  WAYPOINTS = 'roygbv'

  def distance_traveled(instructions = DAY_2_INPUT)
    current_waypoint = WAYPOINTS[0]

    instructions.each_char.reduce(0) do |total_distance, new_waypoint|
      traveled = distance(current_waypoint, new_waypoint)
      current_waypoint = new_waypoint
      total_distance + traveled
    end
  end

  def optimized_instructions(instructions = DAY_2_INPUT)
    counts = instructions.each_char.tally
    sorted_counts = counts.sort_by { |waypoint, _count| -WAYPOINTS.index(waypoint) }.rotate(-1)

    sorted_counts.reduce('') do |memo, (char, count)|
      memo + char * count
    end
  end

  private

  def distance(current, new)
    traveled = ((WAYPOINTS.index(new) - WAYPOINTS.index(current)) % WAYPOINTS.length)
    (traveled.positive? ? traveled : WAYPOINTS.length)
  end
end
