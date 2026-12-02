defmodule Fal.DataStructures.SimplifyRouteTest do
  use ExUnit.Case, async: true

  import Fal.DataStructures.SimplifyRoute

  test "cancellation exposes another opposite pair" do
    assert simplify_route(["N", "E", "W", "S", "W"]) == ["W"]
  end

  test "surviving steps stay in their original order" do
    assert simplify_route(["N", "N", "S", "E", "W", "W"]) == ["N", "W"]
  end

  test "the entire route can cancel" do
    assert simplify_route(["N", "E", "W", "S"]) == []
  end

  test "a loop without adjacent opposites stays intact" do
    assert simplify_route(["N", "E", "S", "W"]) == ["N", "E", "S", "W"]
  end

  test "opposites cancel in either order" do
    assert simplify_route(["S", "N", "W", "E"]) == []
  end

  test "an empty route stays empty" do
    assert simplify_route([]) == []
  end

  test "a single step stays intact" do
    assert simplify_route(["E"]) == ["E"]
  end

  test "steps in the same direction do not cancel" do
    assert simplify_route(["W", "W"]) == ["W", "W"]
  end
end
