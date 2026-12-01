# frozen_string_literal: true

require_relative './input'

# Manage the Inventory of IDs
class Inventory
  def most_common_ids(ids = DAY_1_INPUT)
    top_counts = sorted_id_frequency(ids).slice(0, 3)
    top_counts.flat_map(&:first)
  end

  def least_common_ids(ids = DAY_1_INPUT)
    top_counts = sorted_id_frequency(ids).reverse.slice(0, 3)
    top_counts.flat_map(&:first)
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
