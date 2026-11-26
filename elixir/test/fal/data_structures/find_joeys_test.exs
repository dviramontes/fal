defmodule Fal.DataStructures.FindJoeysTest do
  use ExUnit.Case, async: true

  import Fal.DataStructures.FindJoeys

  test "first supplied example" do
    assert find_joeys("blossom", ["flower", "bloom"]) == ["bloom"]
  end

  test "second supplied example" do
    assert find_joeys("chocolate", ["cocoa", "candy"]) == ["cocoa"]
  end

  test "third supplied example has no joeys" do
    assert find_joeys("cat", ["feline"]) == []
  end

  test "joey letters can be consecutive" do
    assert find_joeys("devil", ["evil"]) == ["evil"]
  end

  test "joey can end on the word's last letter" do
    assert find_joeys("regulate", ["rule"]) == ["rule"]
  end

  test "multiple joeys keep the list's original order" do
    assert find_joeys("masculine", ["manly", "man", "male"]) == ["man", "male"]
  end

  test "letters present but out of order are not a joey" do
    assert find_joeys("stale", ["eat"]) == []
  end

  test "a repeated letter needs that many occurrences in the word" do
    assert find_joeys("abcd", ["abb"]) == []
  end

  test "a repeated letter is matched when the word has enough of them" do
    assert find_joeys("observe", ["see"]) == ["see"]
  end

  test "a synonym that matches until the word runs out is not a joey" do
    assert find_joeys("chart", ["cats"]) == []
  end

  test "the word itself is not a joey" do
    assert find_joeys("bloom", ["bloom"]) == []
  end

  test "a longer synonym containing the word is not a joey" do
    assert find_joeys("cat", ["cats"]) == []
  end

  test "a single-letter synonym can be a joey" do
    assert find_joeys("cat", ["a", "z"]) == ["a"]
  end

  test "duplicate synonyms are kept" do
    assert find_joeys("blossom", ["bloom", "flower", "bloom"]) == ["bloom", "bloom"]
  end
end
