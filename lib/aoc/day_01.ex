defmodule Aoc.Day01 do
  @moduledoc "https://adventofcode.com/2026/day/1"

  def solve(input, direction) do
    parse(input)
    |> Enum.frequencies()
    |> Map.to_list()
    |> Enum.sort_by(&elem(&1, 1), direction)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.map(&String.to_integer/1)
    |> Enum.product()
  end

  def part1(input) do
    solve(input, :desc)
  end

  def part2(input) do
    solve(input, :asc)
  end

  defp parse(input) do
    String.split(input, "\n", trim: true)
  end
end
