defmodule Aoc2026.InputTest do
  use ExUnit.Case, async: true

  @tag :tmp_dir
  test "reads a zero-padded day's input without trimming it", %{tmp_dir: directory} do
    File.write!(Path.join(directory, "day01.txt"), "  first\n\nsecond\n")

    assert Aoc2026.read_input!(1, directory) == "  first\n\nsecond\n"
  end
end
