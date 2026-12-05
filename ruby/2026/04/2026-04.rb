#!/usr/local/bin/ruby

# This program answers Advent of Code 2026 day 04
#
# Author::    Andre Onuki
# License::   GPL3
class Solver
  def solve(input)
    input.map { |line| min(line) }.sum
  end

  def min(str)
    letters = %w[r o y g b v]
    stack = ['']
    i = 0
    while i < str.length
      if str[i] == '?'
        stack = stack.flat_map { |seq| letters.map { |l| seq + l } }
      else
        stack.map! { |seq| seq + str[i] }
      end
      return i + 1 if stack.any? { |seq| match?(seq, str) }

      i += 1
    end
    str.length
  end

  def match?(seq, str)
    str.chars.each_with_index do |c, i|
      next if c == '?'
      return false if c != seq[i % seq.length]
    end
    true
  end

  def solve2(input)
    min(input.join)
  end
end
