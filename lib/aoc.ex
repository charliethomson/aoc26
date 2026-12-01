defmodule Aoc do
  @moduledoc """
  Advent of Code harness.

  Inputs are cached in `inputs/dayNN.txt`. Once a day's input is on disk it is
  never fetched again, so calling `input/1` is safe to do as often as you like.

  Session token is read from `AOC_SESSION`, falling back to a `.session` file
  in the project root.
  """

  @year 2026
  @inputs_dir "inputs"

  def year, do: @year

  @doc "Returns the raw puzzle input for `day`, fetching and caching it if needed."
  def input(day) when is_integer(day) do
    cached(input_path(day), fn -> fetch!(day, "/input") end)
  end

  @doc """
  Returns the example input for `day`, scraped from the puzzle page and cached.

  AoC has no endpoint for examples, so this takes the first `<pre><code>` block
  that follows a paragraph mentioning "example" (or just the first block). If
  it picks the wrong one, edit `inputs/dayNN.example.txt`, it won't be refetched.
  """
  def example(day) when is_integer(day) do
    cached(example_path(day), fn -> day |> fetch!("") |> extract_example!(day) end)
  end

  @doc "Input split into lines, trailing newline dropped."
  def lines(day), do: day |> input() |> String.split("\n", trim: true)

  def input_path(day), do: Path.join(@inputs_dir, "day#{pad(day)}.txt")
  def example_path(day), do: Path.join(@inputs_dir, "day#{pad(day)}.example.txt")

  def pad(day), do: day |> Integer.to_string() |> String.pad_leading(2, "0")

  defp cached(path, fetch) do
    if File.exists?(path) do
      File.read!(path)
    else
      body = fetch.()
      File.mkdir_p!(@inputs_dir)
      # write to a temp file then rename, so a half-written file never sticks around
      tmp = path <> ".tmp"
      File.write!(tmp, body)
      File.rename!(tmp, path)
      body
    end
  end

  @doc false
  def extract_example!(html, day) do
    blocks =
      Regex.scan(~r{<p>(?:(?!</p>).)*</p>\s*<pre><code>(.*?)</code></pre>|<pre><code>(.*?)</code></pre>}s, html,
        capture: :all
      )
      |> Enum.map(fn
        [whole, code | _] when code != "" -> {whole, code}
        [whole, _, code] -> {whole, code}
      end)

    picked =
      Enum.find(blocks, fn {whole, _} -> whole =~ ~r/example/i end) || List.first(blocks)

    case picked do
      {_, code} -> code |> strip_tags() |> unescape()
      nil -> raise "couldn't find an example block on day #{day}'s page"
    end
  end

  defp strip_tags(s), do: Regex.replace(~r/<[^>]+>/, s, "")

  defp unescape(s) do
    s
    |> String.replace("&lt;", "<")
    |> String.replace("&gt;", ">")
    |> String.replace("&quot;", "\"")
    |> String.replace("&#39;", "'")
    |> String.replace("&amp;", "&")
  end

  defp fetch!(day, suffix) do
    ensure_unlocked!(day)

    url = ~c"https://adventofcode.com/#{@year}/day/#{day}#{suffix}"

    headers = [
      {~c"cookie", ~c"session=#{session!()}"},
      {~c"user-agent", String.to_charlist(user_agent())}
    ]

    ssl = [
      verify: :verify_peer,
      cacerts: :public_key.cacerts_get(),
      customize_hostname_check: [
        match_fun: :public_key.pkix_verify_hostname_match_fun(:https)
      ]
    ]

    {:ok, _} = Application.ensure_all_started([:inets, :ssl])

    case :httpc.request(:get, {url, headers}, [ssl: ssl, timeout: 15_000], body_format: :binary) do
      {:ok, {{_, 200, _}, _, body}} ->
        body

      {:ok, {{_, status, _}, _, body}} ->
        raise "fetching day #{day} failed with HTTP #{status}: #{String.trim(body)}"

      {:error, reason} ->
        raise "fetching day #{day} failed: #{inspect(reason)}"
    end
  end

  # puzzles unlock at midnight EST (UTC-5), so 05:00 UTC
  defp ensure_unlocked!(day) do
    {:ok, unlock} = NaiveDateTime.new(@year, 12, day, 5, 0, 0)
    now = NaiveDateTime.utc_now()

    if NaiveDateTime.compare(now, unlock) == :lt do
      raise "day #{day} isn't unlocked yet (unlocks #{unlock} UTC)"
    end
  end

  defp session! do
    token =
      System.get_env("AOC_SESSION") ||
        case File.read(".session") do
          {:ok, s} -> s
          _ -> nil
        end

    case token && String.trim(token) do
      nil -> raise "no session token, set AOC_SESSION or write it to .session"
      "" -> raise "session token is empty"
      t -> t
    end
  end

  # aoc asks automated tools to identify themselves, set AOC_USER_AGENT to
  # something with ur contact info, e.g. "github.com/you/aoc-26 by you@example.com"
  defp user_agent do
    System.get_env("AOC_USER_AGENT") || "aoc-26 elixir harness"
  end
end
