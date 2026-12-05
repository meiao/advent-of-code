require 'minitest/autorun'
require_relative '2026-04'

# Tests for 2026 day 04
class Test2026_04 < Minitest::Test
  def test_part1
    file_name = File.join(File.dirname(__FILE__), './input')
    input = File.readlines(file_name).map(&:strip)
    solver = Solver.new
    assert_equal(16, solver.solve(input))
  end

  # def test_part2
  #  file_name = File.join(File.dirname(__FILE__), './input')
  #  input = File.readlines(file_name).map(&:strip)
  #  solver = Solver.new
  #  assert_equal(1, solver.solve2(input))
  # end
end
