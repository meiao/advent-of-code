require 'minitest/autorun'
require_relative '2026-03'

# Tests for 2026 day 03
class Test2026_03 < Minitest::Test
  def test_part1
    file_name = File.join(File.dirname(__FILE__), './input')
    input = File.readlines(file_name).map(&:strip)
    solver = Solver.new
    assert_equal(5, solver.solve(input))
  end

  def test_part2
    file_name = File.join(File.dirname(__FILE__), './input')
    input = File.readlines(file_name).map(&:strip)
    solver = Solver.new
    assert_equal(6, solver.solve2(input))
  end
end
