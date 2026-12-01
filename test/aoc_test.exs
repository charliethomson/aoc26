defmodule AocTest do
  use ExUnit.Case, async: true

  test "extract_example! picks the block after a paragraph mentioning example" do
    html = """
    <article><p>Some story.</p>
    <pre><code>not this</code></pre>
    <p>For example, consider:</p>
    <pre><code>1 &lt; 2
    <em>a</em> &amp; b
    </code></pre>
    <pre><code>nor this</code></pre></article>
    """

    assert Aoc.extract_example!(html, 1) == "1 < 2\na & b\n"
  end

  test "extract_example! falls back to the first block" do
    html = "<p>Story.</p><pre><code>first</code></pre><pre><code>second</code></pre>"
    assert Aoc.extract_example!(html, 1) == "first"
  end
end
