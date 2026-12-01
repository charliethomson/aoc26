defmodule Aoc.Day09Test do
  use ExUnit.Case, async: true

  alias Aoc.Day09

  # scraped from the puzzle page and cached in inputs/day09.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(9)

  @tag :skip
  test "part 1 example" do
    assert Day09.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day09.part2(example()) == :todo
  end
end
