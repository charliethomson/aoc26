defmodule Aoc.Day02 do
  @moduledoc "https://adventofcode.com/2026/day/2"

  # 0 1 2 3 4 5
  # r o y g b v
  # ^   | ^
  #     ^ =>r=4=l-(y-r);g=1=g-y
  # if we are at y, r reqs a wrap, g doesnt

  @spec steps(integer(), integer()) :: integer()
  def steps(i, c) when i < c, do: 6 - (c - i)
  def steps(i, c) when i == c, do: 6
  def steps(i, c) when i > c, do: i - c

  def part1(input) do
    parse(input)
    |> Enum.reduce(0, fn i, c ->
      c + steps(i, Integer.mod(c, 6))
    end)
  end

  def arrange_get_next(_, freq) when map_size(freq) == 0, do: {:halt, nil, nil}

  def arrange_get_next(current, freq) do
    case Map.get(freq, current, 0) do
      0 ->
        case current do
          0 -> arrange_get_next(6, freq)
          _ -> arrange_get_next(current - 1, freq)
        end

      v ->
        {:cont, current, v}
    end
  end

  def arrange(freq) do
    Enum.reduce_while(100..0//-1, {0, [], freq}, fn _, {current, arrangement, freq} ->
      case arrange_get_next(current, freq) do
        {:halt, _, _} ->
          {:halt, arrangement}

        {:cont, next, count} ->
          {:cont, {next, arrangement ++ List.duplicate(next, count), Map.delete(freq, next)}}
      end
    end)
  end

  def part2(input) do
    instructions = parse(input)
    freq = instructions |> Enum.frequencies()
    steps = arrange(freq)

    steps
    |> Enum.reduce(0, fn i, c ->
      c + steps(i, Integer.mod(c, 6))
    end)
  end

  defp parse(input) do
    String.split(input, "\n", trim: true)
    |> List.first()
    |> String.to_charlist()
    |> Enum.map(fn
      ?r -> 0
      ?o -> 1
      ?y -> 2
      ?g -> 3
      ?b -> 4
      ?v -> 5
    end)
    |> Enum.to_list()
  end
end
