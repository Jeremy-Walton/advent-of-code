# frozen_string_literal: true

require_relative '../../day01/inventory'

RSpec.describe Inventory do
  context '#most_common_ids' do
    it 'returns the 3 most common numbers' do
      seed_input = [1, 2, 3, 4, 1, 3, 2, 2, 3, 4, 4, 4]
      expect(subject.common_ids(ids: seed_input)).to eq [4, 2, 3]
    end

    it 'works for different inputs' do
      seed_input = [1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
      expect(subject.common_ids(ids: seed_input)).to eq [3, 2, 1]
    end
  end

  context '#least_common_ids' do
    it 'returns the 3 least common numbers' do
      seed_input = [1, 2, 3, 4, 1, 3, 2, 2, 2, 3, 4, 4, 4, 4]
      expect(subject.common_ids(frequency: :least, ids: seed_input)).to eq [1, 3, 2]
    end

    it 'works for different inputs' do
      seed_input = [1, 1, 2, 2, 2, 3, 3, 3, 3, 4]
      expect(subject.common_ids(frequency: :least, ids: seed_input)).to eq [4, 1, 2]
    end
  end
end
