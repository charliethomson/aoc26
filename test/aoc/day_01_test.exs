defmodule Aoc.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc.Day01

  # scraped from the puzzle page and cached in inputs/day01.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(1)

  @tag :skip
  test "part 1 example" do
    assert Day01.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day01.part2(example()) == :todo
  end
end
