defmodule Mix.Tasks.Aoc.Fetch do
  @shortdoc "Fetch and cache a day's input and example (no-op if already cached)"
  @moduledoc """
      mix aoc.fetch 3
  """
  use Mix.Task

  @requirements ["app.start"]

  @impl true
  def run([day]) do
    day = String.to_integer(day)
    report(Aoc.input_path(day), fn -> Aoc.input(day) end)
    report(Aoc.example_path(day), fn -> Aoc.example(day) end)
  end

  def run(_), do: Mix.raise("usage: mix aoc.fetch DAY")

  defp report(path, get) do
    verb = if File.exists?(path), do: "cached ", else: "fetched"
    body = get.()
    Mix.shell().info("#{verb} #{path} (#{byte_size(body)} bytes)")
  end
end
