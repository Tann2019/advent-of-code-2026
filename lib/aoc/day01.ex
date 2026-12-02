defmodule Aoc.Day01 do
  @moduledoc "https://adventofcode.com/2026/day/1"

  #  In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the gizmos, contraptions, and apparatuses!
  #  (Multiplying these IDs together gives 186276.)
  #  Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?

  def part1(input) do
    lines = parse(input)
    _numbers = Enum.product(Enum.map(Enum.take(Enum.sort_by(Enum.frequencies(lines |> Enum.map(&String.to_integer/1)), &elem(&1, 1), :desc), 3), fn {id, _count} -> id end))
  end

  # Analyze your list of IDs again. What do you get if you multiply together the three IDs which appear least often?

  def part2(input) do
    lines = parse(input)
    _numbers = Enum.product(Enum.map(Enum.take(Enum.sort_by(Enum.frequencies(lines |> Enum.map(&String.to_integer/1)), &elem(&1, 1), :asc), 3), fn {id, _count} -> id end))

  end

  defp parse(input) do
    String.split(input)
  end
end
