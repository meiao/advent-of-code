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
    chars = str.chars
    (str.length - 1).times do |i|
      return i + 1 if match?(chars.each_slice(i + 1).map(&:join))
    end
    str.length
  end

  def match?(arr)
    seq = arr.shift
    arr.each do |str|
      str.chars.each_with_index do |c, i|
        next if c == '?' || seq[i] == c
        return false unless seq[i] == '?'

        seq[i] = c
      end
    end
    true
  end

  def solve2(input)
    min(input.join)
  end
end
