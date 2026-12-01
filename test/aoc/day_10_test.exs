defmodule Aoc.Day10Test do
  use ExUnit.Case, async: true

  alias Aoc.Day10

  # scraped from the puzzle page and cached in inputs/day10.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(10)

  @tag :skip
  test "part 1 example" do
    assert Day10.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day10.part2(example()) == :todo
  end
end
