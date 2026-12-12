# Recursion

Fibonacci and merge sort in Ruby, written for the
[Recursion project](https://www.theodinproject.com/lessons/ruby-recursion) in The Odin Project's
Ruby course.

## Fibonacci

```ruby
fibs(8)      # => [0, 1, 1, 2, 3, 5, 8, 13]   built with a loop
fibs_rec(8)  # => [0, 1, 1, 2, 3, 5, 8, 13]   built with recursion
```

`fibs_rec(n)` asks for `fibs_rec(n - 1)` and adds the sum of its last two numbers. The base case is
two numbers or fewer.

## Merge sort

```ruby
merge_sort([3, 2, 1, 13, 8, 5, 0, 1])  # => [0, 1, 1, 2, 3, 5, 8, 13]
```

The array is split in half, each half is sorted by calling `merge_sort` again, and the two sorted
halves are merged by repeatedly taking the smaller front item. Arrays of zero or one item are
already sorted, which ends the recursion. It runs in O(n log n) time and leaves the original
array unchanged.

## Run it

```bash
ruby main.rb
bundle install
bundle exec rspec
bundle exec rubocop
```

RSpec and RuboCop also run on GitHub Actions after every push.
