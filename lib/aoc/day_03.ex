defmodule Aoc.Day03 do
  @moduledoc "https://adventofcode.com/2026/day/3"

  def part1(input) do
    map =
      parse(input)
      |> Enum.map(fn row ->
        String.to_charlist(row)
        |> Enum.with_index()
        |> Enum.flat_map(fn
          {?#, i} -> [i]
          _ -> []
        end)
      end)

    mask =
      parse(input)
      |> Enum.with_index()
      |> Enum.flat_map(fn {row, row_index} ->
        String.to_charlist(row)
        |> Enum.with_index()
        |> Enum.map(fn {char, col_index} -> {{row_index, col_index}, char == ?#} end)
      end)
      |> Map.new()

    map
    |> Enum.with_index()
    |> Enum.map(fn {row, row_index} ->
      Enum.reduce_while(Stream.cycle([nil]), {0, row}, fn
        _, {ret, []} ->
          {:halt, ret}

        _, {acc, [first | rest]} ->
          dt =
            rest
            |> Enum.reduce(0, fn second, acc ->
              spread = second - first

              bl = Map.get(mask, {row_index + spread, first}, false)
              br = Map.get(mask, {row_index + spread, second}, false)

              dt = if br && bl, do: 1, else: 0
              # {row_index, first, second, spread, br, bl, dt} |> dbg()

              acc + dt
            end)

          {:cont, {acc + dt, rest}}
      end)
    end)
    |> Enum.sum()
  end

  def point_sub({lx, ly}, {rx, ry}) do
    {lx - rx, ly - ry}
  end

  def point_project({tlx, tly}, {dx, dy}) do
    [
      # tl
      {tlx, tly},
      # tr
      {tlx + dx, tly + dy},
      # bl
      {tlx - dy, tly + dx},
      # br
      {tlx - dy + dx, tly + dx + dy}
    ]
  end

  def point_valid({x, y}, mask) do
    # {x, y, Map.get(mask, {x, y}, false)} |> dbg
    x >= 0 && y >= 0 && Map.get(mask, {x, y}, false)
  end

  def part2(input) do
    map =
      parse(input)
      |> Enum.with_index()
      |> Enum.flat_map(fn {row, row_index} ->
        String.to_charlist(row)
        |> Enum.with_index()
        |> Enum.flat_map(fn
          {?#, col_index} -> [{col_index, row_index}]
          _ -> []
        end)
      end)

    # |> dbg()

    mask =
      parse(input)
      |> Enum.with_index()
      |> Enum.flat_map(fn {row, row_index} ->
        String.to_charlist(row)
        |> Enum.with_index()
        |> Enum.map(fn {char, col_index} -> {{col_index, row_index}, char == ?#} end)
      end)
      |> Map.new()

    # |> dbg()

    Enum.reduce_while(Stream.cycle([nil]), {%{}, map}, fn
      _, {found, [_ | []]} ->
        {:halt, Kernel.map_size(found)}

      _, {found, [first | rest]} ->
        found =
          Enum.reduce(rest, found, fn second, found ->
            # second comes after first, so should be east or south
            {dx, dy} = point_sub(second, first)
            corners = point_project(first, {dx, dy})

            # {dx, dy, first, second, corners} |> dbg
            # Enum.map(corners, fn point -> {point, point_valid(point, mask)} |> dbg end)

            if Enum.all?(corners, &point_valid(&1, mask)),
              do: Map.update(found, corners |> Enum.sort(), [{dx, dy}], &[{dx, dy} | &1]),
              else: found
          end)

        # |> dbg

        {:cont, {found, rest}}
    end)

    # |> dbg()
  end

  defp parse(input) do
    String.split(input, "\n", trim: true)
  end
end
