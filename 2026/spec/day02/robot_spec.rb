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
end
