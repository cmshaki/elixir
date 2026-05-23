# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Structure

This is an Elixir learning repository with two separate areas:

- **`scripts/`** — Standalone `.exs` scripts covering Elixir basics (atoms, maps, structs, strings, processes, flow control, etc.). Run directly with `elixir <file>.exs`.
- **`tutorials/`** — A Mix project (`Tutorials`) with structured modules and tests.

## Mix Project (`tutorials/`)

All Mix commands must be run from the `tutorials/` directory.

```
cd tutorials
mix compile        # compile
mix test           # run all tests
mix test test/tutorials_test.exs   # run a single test file
iex -S mix         # interactive shell with project loaded
```

## Module Organization

The `tutorials/` project organizes modules under the `Tutorials` namespace:

- `Tutorials.Auth.Login` (`lib/auth/login.ex`) — `with` expression chaining for multi-step auth flows
- `Tutorials.Lists` (`lib/lists/lists.ex`) — Custom list operations (sum, reverse, map, concat) implemented with pattern matching and tail recursion
- `Tutorials.Recursion.*` (`lib/recursion/`) — Head vs. tail recursive implementations of factorial, digit sum, digit printing, and number reversal
- `Tutorials.Structs.Expense` (`lib/structs/expense.ex`) — Struct with typed fields, Enum-based queries, and update patterns
- `Tutorials.Structs.SevenWonders` (`lib/structs/seven_wonders.ex`) — Struct demonstrating Enum operations, for comprehensions, and keyword list construction

## Key Patterns in This Codebase

- **Tail recursion with accumulator**: default-valued accumulator parameter defined on a separate line before the clauses (e.g., `def sum_tail_rec(nums, acc \\ 0)`).
- **Pattern matching over conditionals**: base cases are separate function clauses, not `if`/`cond` inside a single function.
- **`with` for multi-step pipelines**: `Tutorials.Auth.Login.login/2` shows the canonical pattern for chaining operations that each return `{:ok, _}` or `{:error, _}`.
- **`defp` for private helpers**: internal recursive steps are private (`concat_func` in `Lists`).
- **`@spec` type annotations**: all public functions in the tutorials modules have `@spec` declarations.
