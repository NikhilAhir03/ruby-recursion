# frozen_string_literal: true

require_relative '../lib/merge_sort'

RSpec.describe '#merge_sort' do
  it 'sorts the examples from the assignment' do
    expect(merge_sort([3, 2, 1, 13, 8, 5, 0, 1])).to eq([0, 1, 1, 2, 3, 5, 8, 13])
    expect(merge_sort([105, 79, 100, 110])).to eq([79, 100, 105, 110])
  end

  it 'handles empty and single item arrays' do
    expect(merge_sort([])).to eq([])
    expect(merge_sort([42])).to eq([42])
  end

  it 'matches Array#sort on random numbers' do
    numbers = Array.new(200) { rand(-1000..1000) }
    expect(merge_sort(numbers)).to eq(numbers.sort)
  end

  it 'does not change the original array' do
    numbers = [3, 1, 2]
    merge_sort(numbers)
    expect(numbers).to eq([3, 1, 2])
  end
end
