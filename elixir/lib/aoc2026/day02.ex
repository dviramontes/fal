defmodule Aoc2026.Day02 do
  @moduledoc """
  [Day 2: Fulminating Farmland](https://adventofcode.com/2026/day/2)

  Part 1: A robot starts at the first red waypoint on an endless path
  with colors in the repeating order `roygbv`. The input is a string of
  those six letters, optionally followed by a newline. Each letter tells
  the robot to move forward to the next waypoint of that color. A move
  costs 1–6 steps: requesting the current color costs 6, not 0. Return
  the total distance traveled. For example, `obbvb` gives `16`.

  Hint: You don't need to build the entire path. What information about
  the robot's current waypoint is enough to figure out the next move?

  Part 2 unlocks after you submit the correct answer to Part 1.
  """
  @waypoint ["r", "o", "y", "g", "b", "v"]

  def part1(input) do
    # "obbvb" => 1 + 3 + 6 + 1 + 5 = 16
    input
    |> String.trim_trailing()
    |> String.graphemes()
    |> Enum.reduce(
      {"r", 0},
      fn next_color, {current_color, total_distance} = _acc ->
        next_color_index =
          Enum.find_index(
            @waypoint,
            fn c -> c == next_color end
          )

        current_color_index =
          Enum.find_index(
            @waypoint,
            fn c -> c == current_color end
          )

        delta = next_color_index - current_color_index

        next_total =
          if delta <= 0 do
            total_distance + delta + 6
          else
            total_distance + delta
          end

        {next_color, next_total}
      end
    )
    |> then(&elem(&1, 1))
  end

  def part2(_input), do: :not_implemented
end
