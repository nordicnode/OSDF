# Research tools adopted (Tier 1)

How OSDF measures the original instead of guessing it. Licence rule
throughout: ship our own MIT code and facts; never Bay 12 assets,
raws, audio, wiki text, or decompiled code. Learn behaviour,
reimplement, verify live.

## Exact RNG (`scripts/df_random.gd`)

Mined from the shipped `g_src/random.{h,cpp}`. The original is a
Mersenne Twister variant with **no tempering step**, a 10-buffer seed
stack (`push`/`pop` uniform/double/triple seeds), scaled-division
`trandom(max)` (not modulo; `max <= 1` consumes nothing), modulo
`loadtrandom`, and a separate modulo-2^30 LCG `basic_random`.
Seeding twists twice before the first output on the push path;
`mt_init` twists 20 times plus one on first draw.

Our simulation still uses the invented xorshift128 `SeededRng`.
`DfRandom` is the exact owner ready for migration, gated against
independently computed vectors (`verify_df_random_raw_gate.gd`).
Migrating call sites changes every seeded outcome, so it happens
system by system against staged evidence, never as a silent swap.
Seeded parity with the original becomes possible exactly where call
order and counts also match.

## Raw parser (`scripts/raw_parser.gd`)

Coverage audit of the shipped 0.47.05 raws, measured 2026-12-18:
78 object files, 17 OBJECT types (31 creature, 13 item, 6 inorganic,
6 language, 5 plant, 3 pattern, 3 reaction, 2 body, and 9 singletons),
981 distinct tokens, 110,518 token instances. Before this, OSDF had
no raw parser at all: species/material knowledge lived in hand-built
tables covering 31 spawnable species.

`RawParser` is the semantics-free first-class parser: object grouping,
token stream with line numbers, parse errors, coverage audit. Per-type
interpreters consume its stream. No raw content ships; it parses
files the user supplies locally, so mod compatibility falls out.

## DFHack staged-experiment harness (`tools/dfhack/`)

Read-only Lua dumpers (`osdf-dump-unit`, `osdf-dump-world`) emitting
JSON lines: personality facets/values/needs/emotions/stress, wounds,
counters, weather, flows, jobs, announcements. Stage a scenario in a
capture copy, dump before/after a known tick span, fit the formula,
gate OSDF on the dumped numbers. This is the route for hidden systems
(personality, bodies, weather) and for discharging VERIFY rows with
quoted evidence instead of analogy.

## Escalation, when capture cannot settle it

REA/Ghidra decompilation typed with df-structures headers, and
dynamic instrumentation, reserved for exact constants/formulas that
staged experiments cannot isolate. Behaviour extracted, code written
fresh, verified staged. Never paste decompiled code into OSDF.
