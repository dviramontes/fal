defmodule Fal.DataStructures.SimplifyRoute do
  @moduledoc """
  Exercise: Simplify a Hiking Route

  Given a list of hiking steps, cancel adjacent pairs that point in opposite
  directions: `"N"` and `"S"`, or `"E"` and `"W"`, in either order. A
  cancellation can bring other steps together. Keep canceling until no
  adjacent opposite pair remains, then return the surviving steps in order.

  Examples:

    * `simplify_route(["N", "E", "W", "S", "W"])` -> `["W"]`
    * `simplify_route(["N", "N", "S", "E", "W", "W"])` -> `["N", "W"]`
    * `simplify_route(["N", "E", "W", "S"])` -> `[]`
    * `simplify_route(["N", "E", "S", "W"])` -> `["N", "E", "S", "W"]`

  Constraints:
    * The input is a list (possibly empty) of `"N"`, `"S"`, `"E"`, and `"W"`
      strings. No input validation is required.
    * Only adjacent opposites cancel. Returning to the starting point does
      not necessarily simplify the route.

  Hint:
    * If you've already simplified a prefix of the route, which of its
      surviving steps could cancel with the next step?
  """

  @spec simplify_route([String.t()]) :: [String.t()]
  def simplify_route(steps) do
    steps
    |> Enum.reduce([], fn
      d, [] = acc ->
        [d | acc]

      d, [h | rest] = acc ->
        cond do
          (d == "N" && h == "S") || (d == "S" && h == "N") ->
            rest

          (d == "W" && h == "E") || (d == "E" && h == "W") ->
            rest

          true ->
            [d | acc]
        end
    end)
    |> Enum.reverse()
  end
end
