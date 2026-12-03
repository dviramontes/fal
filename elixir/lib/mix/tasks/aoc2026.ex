defmodule Mix.Tasks.Aoc2026 do
  use Mix.Task

  @shortdoc "Runs an Advent of Code 2026 solution"
  @moduledoc """
  Runs a day's solution against your saved puzzle input.

      mix aoc2026 DAY [PART]

  `PART` defaults to `1`.
  """

  @impl Mix.Task
  def run(args) do
    {day, part} = parse_args(args)
    suffix = day |> Integer.to_string() |> String.pad_leading(2, "0")
    module = Module.concat(Aoc2026, "Day#{suffix}")
    function = if part == "1", do: :part1, else: :part2

    unless Code.ensure_loaded?(module) and function_exported?(module, function, 1) do
      Mix.raise("Day #{day}, part #{part} is not set up yet")
    end

    day
    |> Aoc2026.read_input!()
    |> then(&apply(module, function, [&1]))
    |> IO.puts()
  end

  defp parse_args([day]), do: parse_args([day, "1"])

  defp parse_args([day, part]) when part in ["1", "2"] do
    case Integer.parse(day) do
      {number, ""} when number in 1..25 -> {number, part}
      _ -> usage_error()
    end
  end

  defp parse_args(_args), do: usage_error()

  defp usage_error, do: Mix.raise("Usage: mix aoc2026 DAY [PART] (day 1–25, part 1 or 2)")
end
