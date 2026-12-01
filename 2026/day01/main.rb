# frozen_string_literal: true

require_relative 'inventory'

common_ids = Inventory.new.top_common_ids

puts common_ids.reduce(:*)
