#!/usr/local/bin/ruby

# This program answers Advent of Code 2026 day 05
#
# Author::    Andre Onuki
# License::   GPL3
class Solver
  def solve(input)
    buttons = make_buttons(input)
    values = [Set['0']]
    3.times do
      set = Set[]
      values[-1].each do |value|
        buttons.each do |button|
          set << button.call(value)
        end
      end
      values << set
    end
    values.inject(:|).map(&:to_i).sum
  end

  def make_buttons(input)
    input.map do |button|
      case button
      when '[bksp]'
        lambda { |value|
          if value.length == 1
            '0'
          else
            value[0..-2]
          end
        }
      when /\[\d\]/
        lambda { |value|
          if value == '0'
            button[1]
          else
            value + button[1]
          end
        }
      when '[oct]'
        ->(value) { value.to_i.to_s(8) }
      when /\[\*\d\]/
        ->(value) { (value.to_i * button[2].to_i).to_s }
      when %r{\[/\d\]}
        ->(value) { (value.to_i / button[2].to_i).to_s }
      when /\[\d->\d\]/
        ->(value) { value.tr(button[1], button[4]).to_i.to_s }
      end
    end
  end

  def solve2(input)
    buttons = make_buttons(input)
    values = Set[]
    last_values = Set['0']
    loop do
      new_values = Set[]
      last_values.each do |value|
        buttons.each do |button|
          new_value = button.call(value)
          new_values << new_value if new_value.length <= 4
        end
      end
      break if new_values.subtract(values).empty?

      values.merge(new_values)
      last_values = new_values
    end
    values.map(&:to_i).sum
  end
end
