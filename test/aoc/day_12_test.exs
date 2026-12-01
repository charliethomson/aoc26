defmodule Aoc.Day12Test do
  use ExUnit.Case, async: true

  alias Aoc.Day12

  # scraped from the puzzle page and cached in inputs/day12.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(12)

  @tag :skip
  test "part 1 example" do
    assert Day12.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day12.part2(example()) == :todo
  end
end
