defmodule Mix.Tasks.Aoc.Gen do
  @shortdoc "Generate boilerplate for a day (never overwrites)"
  @moduledoc """
      mix aoc.gen 3
      mix aoc.gen 1..12
  """
  use Mix.Task

  @templates Path.expand("../../../priv/templates", __DIR__)

  @impl true
  def run([arg]) do
    arg |> parse_days() |> Enum.each(&gen/1)
  end

  def run(_), do: Mix.raise("usage: mix aoc.gen DAY | FIRST..LAST")

  defp parse_days(arg) do
    case String.split(arg, "..") do
      [a, b] -> String.to_integer(a)..String.to_integer(b)
      [a] -> [String.to_integer(a)]
    end
  end

  defp gen(day) do
    assigns = [day: day, pad: Aoc.pad(day), year: Aoc.year()]

    write("lib/aoc/day_#{assigns[:pad]}.ex", "day.ex.eex", assigns)
    write("test/aoc/day_#{assigns[:pad]}_test.exs", "day_test.exs.eex", assigns)
  end

  defp write(path, template, assigns) do
    if File.exists?(path) do
      Mix.shell().info("skip   #{path}")
    else
      File.mkdir_p!(Path.dirname(path))
      File.write!(path, EEx.eval_file(Path.join(@templates, template), assigns: assigns))
      Mix.shell().info("create #{path}")
    end
  end
end
