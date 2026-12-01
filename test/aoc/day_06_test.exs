defmodule Aoc.Day06Test do
  use ExUnit.Case, async: true

  alias Aoc.Day06

  # scraped from the puzzle page and cached in inputs/day06.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(6)

  @tag :skip
  test "part 1 example" do
    assert Day06.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day06.part2(example()) == :todo
  end
end
