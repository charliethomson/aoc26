defmodule Aoc.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc.Day02

  # scraped from the puzzle page and cached in inputs/day02.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(2)

  test "part 1 example" do
    assert Day02.part1(example()) == 16
  end

  test "part 2 example" do
    assert Day02.part2(example()) == :todo
  end
end
