defmodule Aoc2026.Day01Test do
  use ExUnit.Case, async: true

  alias Aoc2026.Day01

  @sample """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "part 1 matches the official example" do
    assert Day01.part1(@sample) == 186_276
  end

  test "part 1 ranks IDs by frequency, not numerical value" do
    assert Day01.part1("999\n7\n11\n7\n13\n11\n7\n13\n11\n7") == 1_001
  end

  test "part 2 matches the official example" do
    assert Day01.part2(@sample) == 193_050
  end
end
