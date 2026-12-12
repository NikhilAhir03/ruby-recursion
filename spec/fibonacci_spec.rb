# frozen_string_literal: true

require_relative '../lib/fibonacci'

RSpec.describe 'Fibonacci' do
  [[:fibs, 'with a loop'], [:fibs_rec, 'with recursion']].each do |method_name, how|
    describe "##{method_name} (#{how})" do
      it 'returns the first eight numbers' do
        expect(send(method_name, 8)).to eq([0, 1, 1, 2, 3, 5, 8, 13])
      end

      it 'handles 0, 1 and 2' do
        expect(send(method_name, 0)).to eq([])
        expect(send(method_name, 1)).to eq([0])
        expect(send(method_name, 2)).to eq([0, 1])
      end
    end
  end

  it 'gives the same answer both ways' do
    expect(fibs_rec(30)).to eq(fibs(30))
  end
end
