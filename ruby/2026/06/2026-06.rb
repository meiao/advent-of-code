#!/usr/local/bin/ruby

# This program answers Advent of Code 2026 day 06
#
# Author::    Andre Onuki
# License::   GPL3
class Solver
  def solve(input)
    connections = build_connections(input)
    grid = build_grid(connections)
    middle = Math.sqrt(grid.size).floor / 2
    grid[[middle, middle]]
  end

  def build_connections(input)
    hash = Hash.new { |h, k| h[k] = [] }
    input.each do |line|
      light, lights = line.split('-')
      light = light.to_i
      lights.split(',').map(&:to_i).each do |other|
        hash[light] << other
        hash[other] << light
      end
    end
    hash
  end

  def build_grid(connections)
    grid = {}
    first_key, values = connections.entries.filter { |_, v| v.size == 2 }.first
    grid[[0, 0]] = first_key
    grid[[1, 0]] = values[0]
    grid[[0, 1]] = values[1]
    max_dim = Math.sqrt(connections.size) - 1
    max_diag = (Math.sqrt(connections.size) - 1) * 2
    2.upto(max_diag) do |i|
      positions = diag(i)
      # need to calculate internal cells before edges
      positions << positions.shift
      positions.each do |pos|
        next if pos[0] > max_dim || pos[1] > max_dim

        next_value = value_for(pos, grid, connections)
        next if next_value.nil?

        grid[pos] = next_value
      end
    end
    grid
  end

  def diag(i)
    (0..i).map { |n| [n, i - n] }
  end

  def value_for(pos, grid, connections)
    values1 = connections[grid[[pos[0] - 1, pos[1]]]]
    values2 = connections[grid[[pos[0], pos[1] - 1]]]
    if values1.empty?
      (values2 - grid.values)[0]
    elsif values2.empty?
      (values1 - grid.values)[0]
    else
      (values1.intersection(values2) - grid.values)[0]
    end
  end
end
