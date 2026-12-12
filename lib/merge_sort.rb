# frozen_string_literal: true

# Sorts an array with merge sort: split it in half, sort each half the same way,
# then merge the two sorted halves back together.
def merge_sort(array)
  return array.dup if array.length <= 1

  middle = array.length / 2
  merge(merge_sort(array[0...middle]), merge_sort(array[middle..]))
end

def merge(left, right)
  merged = []
  merged << (left.first <= right.first ? left.shift : right.shift) until left.empty? || right.empty?
  merged + left + right
end
