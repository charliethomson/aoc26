defmodule Aoc.Day07Test do
  use ExUnit.Case, async: true

  alias Aoc.Day07

  # scraped from the puzzle page and cached in inputs/day07.example.txt,
  # edit that file if it grabbed the wrong block
  defp example, do: Aoc.example(7)

  @tag :skip
  test "part 1 example" do
    assert Day07.part1(example()) == :todo
  end

  @tag :skip
  test "part 2 example" do
    assert Day07.part2(example()) == :todo
  end
end
