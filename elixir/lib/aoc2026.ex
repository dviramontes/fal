defmodule Aoc2026 do
  @moduledoc "Shared input loading for Advent of Code 2026."

  @doc "Reads a day's raw input, preserving whitespace."
  @spec read_input!(1..25, Path.t()) :: binary()
  def read_input!(day, directory \\ "inputs/aoc2026") when day in 1..25 do
    filename = "day#{String.pad_leading(Integer.to_string(day), 2, "0")}.txt"
    directory |> Path.join(filename) |> File.read!()
  end
end
