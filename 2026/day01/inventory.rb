# frozen_string_literal: true

require_relative './input'

# Manage the Inventory of IDs
class Inventory
  def common_ids(frequency: :most, ids: DAY_1_INPUT)
    sorted_id_frequency(ids).tap do |arr|
      arr.reverse! unless frequency == :most
    end.slice(0, 3).flat_map(&:first)
  end

  private

  def sorted_id_frequency(ids)
    counts = ids.each_with_object({}) do |id, memo|
      memo[id] ||= 0
      memo[id] += 1
    end

    counts.sort { |a, b| b.last <=> a.last }
  end
end

# And here is the solution if I had remembered tally and sort_by exists...

# class Inventory
#   def common_ids(frequency: :most, ids: DAY_1_INPUT)
#     ids.tally.sort_by { |_num, count| -count }.tap do |arr|
#       arr.reverse! unless frequency == :most
#     end.first(3).map(&:first)
#   end
# end
