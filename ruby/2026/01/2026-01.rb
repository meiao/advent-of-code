#!/usr/local/bin/ruby

# This program answers Advent of Code 2026 day 01
#
# Author::    Andre Onuki
# License::   GPL3
class Solver
  def solve(input)
    input.tally
         .to_a
         .sort_by { it[1] }[-3..]
         .map { it[0].to_i }
         .inject(:*)
  end

  def solve2(input)
    input.tally
         .to_a
         .sort_by { it[1] }[..2]
         .map { it[0].to_i }
         .inject(:*)
  end
end
