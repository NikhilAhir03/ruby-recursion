# frozen_string_literal: true

# The first n numbers of the Fibonacci sequence: 0, 1, 1, 2, 3, 5, ...

# Built with a loop.
def fibs(count)
  sequence = [0, 1].first(count)
  sequence << (sequence[-1] + sequence[-2]) while sequence.length < count
  sequence
end

# Built with recursion: the sequence for n is the sequence for n - 1 plus one
# more number.
def fibs_rec(count)
  return [0, 1].first(count) if count <= 2

  previous = fibs_rec(count - 1)
  previous + [previous[-1] + previous[-2]]
end
