defmodule Aoc.Day04 do
  @moduledoc "https://adventofcode.com/2026/day/4"

  # Consider:
  #               v  cyclical v
  # pat    = ??a??|??a??|??a??|
  # target = ??a??|?aab?|aaabb|
  # the question marks must resolve progressively
  # | px | tx | pc | tc |
  # |----|----|----|----|
  # | 0  | 0  | ?  | ?  | <- unresolvable
  # | 1  | 1  | ?  | ?  | <- unresolvable
  # | 2  | 2  | a  | a  | <- 👍
  # | 3  | 3  | ?  | ?  | <- unresolvable
  # | 4  | 4  | ?  | ?  | <- unresolvable
  # <cycle px>
  # | 0  | 5  | ?  | ?  | <- unresolvable
  # | 1  | 6  | ?  | a  | <- pc is unresolved, tc resolves it, update p[px] to tc
  # | 2  | 7  | a  | a  | <- 👍
  # | 3  | 8  | ?  | b  | <- pc is unresolved, tc resolves it, update p[px] to tc
  # | 4  | 9  | ?  | ?  | <- unresolvable
  # <cycle px>
  # | 0  | 10 | ?  | a  | <- pc is unresolved, tc resolves it, update p[px] to tc
  # | 1  | 11 | a* | a  | <- 👍
  # | 2  | 12 | a  | a  | <- 👍
  # | 3  | 13 | b* | b  | <- 👍
  # | 4  | 14 | ?  | b  | <- pc is unresolved, tc resolves it, update p[px] to tc
  def resolve_pattern(length, target) do
    pat_map =
      0..length |> Map.new(fn i -> {i, "?"} end)

    {resolved_pat, is_match} =
      target
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.reduce_while({pat_map, true}, fn {tc, tx}, {pat, _} ->
        px = Integer.mod(tx, length)
        pc = Map.get(pat, px)

        case {pc, tc} do
          # unresolvable
          {"?", "?"} ->
            {:cont, {pat, true}}

          # target doesnt care
          {_, "?"} ->
            {:cont, {pat, true}}

          # resolvable
          {"?", tc} ->
            {:cont, {Map.put(pat, px, tc), true}}

          {pc, tc} when pc == tc ->
            {:cont, {pat, true}}

          {_pc, _tc} ->
            # {:broken, pat, target, pc, tc, px, tx} |> dbg()
            {:halt, {pat, false}}
        end
      end)

    resolved_pat = 0..(length - 1) |> Enum.map(&Map.get(resolved_pat, &1)) |> Enum.join()
    # {length, resolved_pat, target, is_match} |> dbg()

    if is_match,
      do: resolved_pat,
      else: nil
  end

  def part1(input) do
    parse(input)
    |> Enum.map(fn line ->
      1..String.length(line)
      |> Enum.find(&resolve_pattern(&1, line))
    end)
    |> Enum.sum()
  end

  def part2(input) do
    line = parse(input) |> Enum.join()

    1..String.length(line)
    |> Enum.find(&resolve_pattern(&1, line))
  end

  defp parse(input) do
    String.split(input, "\n", trim: true)
  end
end
