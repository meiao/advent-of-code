require 'minitest/autorun'
require_relative '2026-06'

# Tests for 2026 day 06
class Test2026_06 < Minitest::Test
  def test_part1
    file_name = File.join(File.dirname(__FILE__), './input')
    input = File.readlines(file_name).map(&:strip)
    solver = Solver.new
    assert_equal(6, solver.solve(input))
  end
end
