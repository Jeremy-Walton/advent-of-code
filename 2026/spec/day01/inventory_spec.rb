# frozen_string_literal: true

require_relative '../../day01/inventory'

RSpec.describe Inventory do
  context '#top_common_ids' do
    it 'returns the 3 most common numbers' do
      seed_input = [1, 2, 3, 4, 1, 3, 2, 2, 3, 4, 4, 4]
      expect(described_class.new(seed_input).top_common_ids).to eq [4, 2, 3]
    end

    it 'works for different inputs' do
      seed_input = [1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
      expect(described_class.new(seed_input).top_common_ids).to eq [3, 2, 1]
    end
  end
end
