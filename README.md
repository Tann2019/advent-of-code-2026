# Advent of Code 2026

My [Advent of Code 2026](https://adventofcode.com/2026) solutions, written in Elixir while learning the language.

## Setup

Tool versions are pinned in `mise.toml` (Erlang 27, Elixir 1.18):

```sh
mise install
```

## Usage

```sh
mix aoc.gen 2   # scaffold lib/aoc/day02.ex, its test, and inputs/day02.txt
mix aoc 2       # run both parts against inputs/day02.txt
mix test        # run the example tests
iex -S mix      # poke at things interactively
```

Paste your puzzle input into `inputs/dayNN.txt`. Inputs are gitignored, as the Advent of Code author asks that they not be shared.
