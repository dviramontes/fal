# Fal — Elixir

## Setup

Requires Elixir 1.20+ and a compatible Erlang/OTP runtime. There are no external dependencies to install.

## Commands

Run these from `elixir/`:

```bash
just test             # Run ExUnit tests (mix test)
just test-ds          # Run data structure exercises
just test-one test/fal/data_structures/minutes_until_apocalypse_test.exs:6
just test-coverage    # Run tests with coverage
just fmt             # Format Elixir source and tests
just check           # Check formatting, compile strictly, and run tests
just iex             # Start an interactive session with the project loaded
```

Mix equivalents are `mix test`, `mix format`, and `iex -S mix`. For commands from the repository root, see [Running Tests](../README.md#running-tests).

## Exercise Layout

Place exercise modules under `lib/fal/`, grouped by topic (for example, `data_structures`, `concurrency`, `data_processing`, or `financial`). Put matching `*_test.exs` files under `test/fal/` with the same topic layout.

Put exercise descriptions in module documentation and use ExUnit assertions in tests. Follow the shared [exercise authoring guidance](../AGENTS.md#adding-exercises).

## Advent of Code 2026

Use `Aoc2026.Day01` as the template for each day. Add puzzle notes to the day's module in `lib/aoc2026/` and sample cases to the matching test file (for example, `test/aoc2026/day01_test.exs`). Each part takes the raw input string so it can be tested with samples without reading a file.

From `elixir/`, create `inputs/aoc2026/` and save your personal input as `day01.txt` (use two digits for each day). This directory is ignored by Git. Run `mix test test/aoc2026` for the Advent of Code tests. Once you've implemented a part, run it against your input:

```bash
mix aoc2026 1    # Day 1, Part 1 (default)
mix aoc2026 1 2  # Day 1, Part 2
```
