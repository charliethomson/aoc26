defmodule Aoc.Day04Test do
  use ExUnit.Case, async: true

  alias Aoc.Day04

  # scraped from the puzzle page and cached in inputs/day04.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(4)

  @tag :skip
  test "part 1 example" do
    assert Day04.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day04.part2(example()) == :todo
  end
end
