defmodule Aoc.Day08Test do
  use ExUnit.Case, async: true

  alias Aoc.Day08

  # scraped from the puzzle page and cached in inputs/day08.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(8)

  @tag :skip
  test "part 1 example" do
    assert Day08.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day08.part2(example()) == :todo
  end
end
