require 'minitest/autorun'
require_relative '2026-02'

# Tests for 2026 day 02
class Test2026_02 < Minitest::Test
  def test_part1
    solver = Solver.new
    assert_equal(11, solver.solve('roygbv'))
    assert_equal(30, solver.solve('vbgyor'))
    assert_equal(35, solver.solve('vvvvvv'))
  end

  def test_part2
    solver = Solver.new
    assert_equal(103, solver.solve2('roygbvroygbvroygbv'))
  end
end
