defmodule Aoc.Day03Test do
  use ExUnit.Case, async: true

  alias Aoc.Day03

  # scraped from the puzzle page and cached in inputs/day03.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(3)

  @tag :skip
  test "part 1 example" do
    assert Day03.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day03.part2(example()) == :todo
  end
end
