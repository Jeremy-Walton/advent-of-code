# frozen_string_literal: true

require_relative '../../day02/robot'

RSpec.describe Robot do
  context '#distance_traveled' do
    it 'travels a short path' do
      # jump 6, the 1 on each subsequent
      expect(subject.distance_traveled('roygbv')).to eq 11
    end

    it 'travels a medium path' do
      expect(subject.distance_traveled('vbgyor')).to eq 30
    end

    it 'travels a long path' do
      # jumps 5 on the first and 6 on each subsequent
      expect(subject.distance_traveled('vvvvvv')).to eq 35
    end
  end

  context '#optimized_instructions' do
    it 'lays out the best distance for a short path' do
      expect(subject.optimized_instructions('rybryb')).to eq 'rrbbyy' # 32
    end

    it 'lays out the best distance for another short path' do
      expect(subject.optimized_instructions('vrvbvg')).to eq 'rvvvbg' # 33
    end

    it 'lays out the best distance for a medium path' do
      expect(subject.optimized_instructions('groovyyoyo')).to eq 'rvgyyyoooo' # 55
    end

    it 'lays out the best distance for a long path' do
      expect(subject.optimized_instructions('roygbvroygbvroygbv')).to eq 'rrrvvvbbbgggyyyooo' # 103
    end
  end
end
