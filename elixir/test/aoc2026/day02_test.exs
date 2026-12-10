defmodule Aoc2026.Day02Test do
  use ExUnit.Case, async: true

  alias Aoc2026.Day02

  test "part 1 matches the official examples" do
    assert Day02.part1("obbvb") == 16
    assert Day02.part1("roygbv") == 11
    assert Day02.part1("vbgyor") == 30
    assert Day02.part1("vvvvvv") == 35
  end

  test "part 1 moves a full cycle when the first instruction is red" do
    assert Day02.part1("r") == 6
  end

  test "part 1 accepts a trailing newline from the input file" do
    assert Day02.part1("o\n") == 1
  end

  test "part 2 matches the official examples" do
    assert Day02.part2("rybryb") == 32
    assert Day02.part2("vrvbvg") == 33
    assert Day02.part2("groovyyoyo") == 55
    assert Day02.part2("roygbvroygbvroygbv") == 103
  end

  test "part 2 counts a full cycle for every instruction when all colors are red" do
    assert Day02.part2("rrr") == 18
  end

  test "part 2 also rearranges programs without any red instructions" do
    assert Day02.part2("ob") == 7
  end

  test "part 2 accepts a trailing newline from the input file" do
    assert Day02.part2("rybryb\n") == 32
  end
end
