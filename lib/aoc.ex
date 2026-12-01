defmodule Aoc do
  @moduledoc """
  Advent of Code 2026 helpers.

  Each day lives in `Aoc.DayNN` and exposes `part1/1` and `part2/1`,
  both taking the raw puzzle input as a string.
  """

  @doc "Zero-pads a day number: 1 -> \"01\"."
  def pad(day), do: day |> to_string() |> String.pad_leading(2, "0")

  @doc "Module for a given day: 1 -> Aoc.Day01."
  def module(day), do: Module.concat(Aoc, "Day#{pad(day)}")

  @doc "Path of the (gitignored) input file for a day."
  def input_path(day), do: Path.join("inputs", "day#{pad(day)}.txt")

  @doc "Reads the puzzle input for a day."
  def input(day), do: day |> input_path() |> File.read!()
end
