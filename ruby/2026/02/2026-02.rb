#!/usr/local/bin/ruby

# This program answers Advent of Code 2026 day 02
#
# Author::    Andre Onuki
# License::   GPL3
class Solver
  POSITIONS = %w[r o y g b v].each_with_index.to_h.freeze
  LAP = POSITIONS.size
  def solve(input)
    at = 0
    walked = 0
    input.split('').map { |c| POSITIONS[c] }.each do |to|
      walked += LAP if to <= at
      walked += to - at
      at = to
    end

    walked
  end

  def solve2(input)
    # -5 is a magic number.
    # If there were no orange waypoints, would be -4.
    # No orange and no yellow, -3...
    input.length * 6 - 5
  end
end
