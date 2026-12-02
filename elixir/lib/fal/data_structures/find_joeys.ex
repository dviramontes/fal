defmodule Fal.DataStructures.FindJoeys do
  @moduledoc """
  Exercise: Kangaroo Words

  A kangaroo word contains a shorter synonym (its "joey") whose letters appear
  in order, but not necessarily consecutively. Given a lowercase word and a
  list of its synonyms, return all the joeys in the list's original order.
  The synonyms are provided; there is no need to determine whether two words
  mean the same thing.

  Examples:

    * `find_joeys("blossom", ["flower", "bloom"])` -> `["bloom"]`
    * `find_joeys("chocolate", ["cocoa", "candy"])` -> `["cocoa"]`
    * `find_joeys("cat", ["feline"])` -> `[]`

  Constraints:
    * The word and every synonym are nonempty strings of lowercase ASCII
      letters.
    * The synonym list is nonempty.
    * A joey is strictly shorter than the word, so the word itself is never
      its own joey.
    * Each letter of the word can be used at most once, so a joey that repeats
      a letter needs that many occurrences in the word, in the right places.
    * Duplicate synonyms are kept: each entry is judged on its own.
    * Inputs satisfy these constraints; no input validation is required.

  Hints:
    * Solve it for a single synonym first: is this one a joey of the word?
    * Walk the word once. What do you need to remember about the synonym as
      you go?
  """

  @spec find_joeys(String.t(), [String.t()]) :: [String.t()]
  def find_joeys(word, synonyms) do
    Enum.filter(synonyms, fn synonym ->
      case String.length(synonym) < String.length(word) do
        true -> helper(word, synonym)
        _ -> false
      end
    end)
  end

  defp helper(word, synonym) do
    String.graphemes(word)
    |> Enum.reduce_while(String.graphemes(synonym), fn
      _c, [] ->
        {:halt, []}

      c, [h | rest] = acc ->
        if h == c do
          {:cont, rest}
        else
          {:cont, acc}
        end
    end)
    |> then(&(&1 == []))
  end
end
