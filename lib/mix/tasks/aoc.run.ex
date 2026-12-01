defmodule Mix.Tasks.Aoc.Run do
  @shortdoc "Run a day against the real input"
  @moduledoc """
      mix aoc.run 3        # both parts
      mix aoc.run 3 2      # just part 2
      mix aoc.run 3 -e     # against the example instead
  """
  use Mix.Task

  @requirements ["app.start"]

  @impl true
  def run(args) do
    {opts, args} = OptionParser.parse!(args, strict: [example: :boolean], aliases: [e: :example])
    run(args, opts[:example] || false)
  end

  defp run([day | rest], example?) do
    day = String.to_integer(day)
    mod = Module.concat(Aoc, "Day#{Aoc.pad(day)}")

    unless Code.ensure_loaded?(mod) do
      Mix.raise("#{inspect(mod)} doesn't exist, run `mix aoc.gen #{day}`")
    end

    input = if example?, do: Aoc.example(day), else: Aoc.input(day)

    parts =
      case rest do
        [] -> [1, 2]
        [p] -> [String.to_integer(p)]
      end

    for part <- parts do
      {us, result} = :timer.tc(mod, :"part#{part}", [input])
      Mix.shell().info("day #{day} part #{part}: #{inspect(result)}  (#{format_time(us)})")
    end
  end

  defp run(_, _), do: Mix.raise("usage: mix aoc.run DAY [PART] [--example]")

  defp format_time(us) when us < 1_000, do: "#{us}µs"
  defp format_time(us) when us < 1_000_000, do: "#{Float.round(us / 1_000, 2)}ms"
  defp format_time(us), do: "#{Float.round(us / 1_000_000, 2)}s"
end
