# frozen_string_literal: true

require_relative 'lib/fibonacci'
require_relative 'lib/merge_sort'

puts "fibs(8)     => #{fibs(8).inspect}"
puts "fibs_rec(8) => #{fibs_rec(8).inspect}"
puts "merge_sort([3, 2, 1, 13, 8, 5, 0, 1]) => #{merge_sort([3, 2, 1, 13, 8, 5, 0, 1]).inspect}"
puts "merge_sort([105, 79, 100, 110])       => #{merge_sort([105, 79, 100, 110]).inspect}"
