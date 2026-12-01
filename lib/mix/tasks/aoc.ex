defmodule Mix.Tasks.Aoc do
  @shortdoc "Runs a day's solution: mix aoc 1"
  @moduledoc """
  Runs both parts of a day against `inputs/dayNN.txt`.

      mix aoc 1
  """
  use Mix.Task

  @impl true
  def run([day]) do
    Mix.Task.run("compile")

    day = String.to_integer(day)
    module = Aoc.module(day)

    unless Code.ensure_loaded?(module) do
      Mix.raise("#{inspect(module)} does not exist. Create it with: mix aoc.gen #{day}")
    end

    input =
      case File.read(Aoc.input_path(day)) do
        {:ok, ""} ->
          Mix.raise("#{Aoc.input_path(day)} is empty. Paste your puzzle input into it.")

        {:ok, input} ->
          input

        {:error, _} ->
          Mix.raise("Missing #{Aoc.input_path(day)}. Paste your puzzle input into it.")
      end

    for part <- [:part1, :part2] do
      {micros, result} = :timer.tc(module, part, [input])
      Mix.shell().info("#{part}: #{inspect(result)}  (#{Float.round(micros / 1000, 2)} ms)")
    end
  end

  def run(_), do: Mix.raise("Usage: mix aoc DAY")
end
