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

  Part 2: Rearrange the program to maximize the total distance, using
  every instruction exactly once and still starting at red. Return the
  maximum distance. For example, `rybryb` can become `rrbbyy`, giving `32`.

  Hint: Each move adds the change in waypoint index, plus 6 if the index
  stays the same or decreases. What happens when you sum those changes?
  """
  @waypoint ["r", "o", "y", "g", "b", "v"]

  def part1(input) do
    input
    |> parse()
    |> distance()
  end

  def part2(input) do
    input
    |> parse()
    |> Enum.sort_by(&waypoint/1, :desc)
    |> distance()
  end

  defp parse(input) do
    input
    |> String.trim_trailing()
    |> String.graphemes()
  end

  defp waypoint(element) do
    case element do
      "r" -> 6
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
    end
  end

  def distance(program) do
    program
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
end
