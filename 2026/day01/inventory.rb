# frozen_string_literal: true

require_relative './input'

# Manage the Inventory of IDs
class Inventory
  def initialize(all_ids = DAY_1_INPUT)
    @all_ids = all_ids
  end

  def top_common_ids
    counts = @all_ids.each_with_object({}) do |id, memo|
      memo[id] ||= 0
      memo[id] += 1
    end

    top_counts = counts.sort { |a, b| b.last <=> a.last }.slice(0, 3)

    top_counts.flat_map(&:first)
  end
end
