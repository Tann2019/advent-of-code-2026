defmodule Mix.Tasks.Aoc.Gen do
  @shortdoc "Scaffolds a new day: mix aoc.gen 2"
  @moduledoc """
  Creates the solution module, test file and empty input file for a day.

      mix aoc.gen 2
  """
  use Mix.Task

  @impl true
  def run([day]) do
    day = String.to_integer(day)
    pad = Aoc.pad(day)

    create("lib/aoc/day#{pad}.ex", solution(day, pad))
    create("test/aoc/day#{pad}_test.exs", test(pad))
    create(Aoc.input_path(day), "")
  end

  def run(_), do: Mix.raise("Usage: mix aoc.gen DAY")

  defp create(path, contents) do
    if File.exists?(path) do
      Mix.shell().info("skipped  #{path} (already exists)")
    else
      File.mkdir_p!(Path.dirname(path))
      File.write!(path, contents)
      Mix.shell().info("created  #{path}")
    end
  end

  defp solution(day, pad) do
    ~s'''
    defmodule Aoc.Day#{pad} do
      @moduledoc "https://adventofcode.com/2026/day/#{day}"

      def part1(input) do
        _lines = parse(input)
        :todo
      end

      def part2(input) do
        _lines = parse(input)
        :todo
      end

      defp parse(input) do
        String.split(input, "\\n", trim: true)
      end
    end
    '''
  end

  defp test(pad) do
    ~s'''
    defmodule Aoc.Day#{pad}Test do
      use ExUnit.Case, async: true

      alias Aoc.Day#{pad}

      # Paste the example from the puzzle description here.
      @example """
      """

      # Remove the :skip tags once the example and expected answers are filled in.
      @tag :skip
      test "part 1" do
        assert Day#{pad}.part1(@example) == :todo
      end

      @tag :skip
      test "part 2" do
        assert Day#{pad}.part2(@example) == :todo
      end
    end
    '''
  end
end
