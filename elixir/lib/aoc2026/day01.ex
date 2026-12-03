defmodule Aoc2026.Day01 do
  @moduledoc """
  [Day 1: Dusty Shed](https://adventofcode.com/2026/day/1)

  Part 1: The input contains one integer container ID per line. Find the
  three distinct IDs that occur most often and return the product of the
  IDs themselves, not their counts. The official example returns `186_276`.

  Hint: Keep each ID paired with its count so you can compare counts
  without losing the IDs you need to multiply.

  Part 2: Find the three distinct IDs that occur least often and return
  their product. The official example returns `193_050`.
  """

  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :desc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end

  def part2(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), :asc)
    |> Enum.take(3)
    |> Enum.map(&elem(&1, 0))
    |> Enum.product()
  end
end
