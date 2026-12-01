defmodule Aoc.Day11Test do
  use ExUnit.Case, async: true

  alias Aoc.Day11

  # scraped from the puzzle page and cached in inputs/day11.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(11)

  @tag :skip
  test "part 1 example" do
    assert Day11.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day11.part2(example()) == :todo
  end
end
