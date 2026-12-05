require 'minitest/autorun'
require_relative '2026-05'

# Tests for 2026 day 05
class Test2026_05 < Minitest::Test
  def test_part1
    file_name = File.join(File.dirname(__FILE__), './input')
    input = File.readlines(file_name)[0].strip.split(' ')
    solver = Solver.new
    assert_equal(4268, solver.solve(input))
  end

  def test_part2
    file_name = File.join(File.dirname(__FILE__), './input')
    input = File.readlines(file_name)[0].strip.split(' ')
    solver = Solver.new
    assert_equal(35_332_647, solver.solve2(input))
  end
end
