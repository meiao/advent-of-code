#!/usr/local/bin/ruby

# This program answers Advent of Code 2026 day 03
#
# Author::    Andre Onuki
# License::   GPL3
class Solver
  def solve(input)
    lines = build_lines(input)
    is_tree = build_is_tree(lines)

    squares = 0
    lines.each_with_index do |line, y|
      until line.empty?
        x1 = line.shift
        line.count do |x2|
          y2 = y + x2 - x1
          squares += 1 if is_tree[[x1, y2]] && is_tree[[x2, y2]]
        end
      end
    end
    squares
  end

  def build_lines(input)
    input.map do |line|
      line.each_char.with_index.filter_map { |c, i| i if c == '#' }
    end
  end

  def build_is_tree(lines)
    is_tree = Hash.new(false)
    lines.each_with_index do |line, y|
      line.each do |x|
        is_tree[[x, y]] = true
      end
    end
    is_tree
  end

  def solve2(input)
    is_tree = build_is_tree(build_lines(input))
    is_tree.keys.combination(2).count do |(x1, y1), (x2, y2)|
      # changing the element wont affect the key set
      is_tree[[x1, y1]] = false
      dx = x2 - x1
      dy = y2 - y1
      # check if oposing points are trees
      is_tree[[x1 - dy, y1 + dx]] && is_tree[[x2 - dy, y2 + dx]]
    end
  end
end
