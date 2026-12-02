defmodule Aoc.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Day01

  # Paste the example from the puzzle description here.
  @example """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  # Remove the :skip tags once the example and expected answers are filled in.

  test "part 1" do
    assert Day01.part1(@example) == 186276
  end

  @tag :skip
  test "part 2" do
    assert Day01.part2(@example) == 193050
  end
end
