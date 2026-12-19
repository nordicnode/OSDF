# DFHack staged-experiment dumpers

Read-only ground-truth state dumpers for measuring hidden DF 0.47.05
formulas (stress, wounds, needs, weather, fluids) instead of guessing
them. Written for OSDF, MIT.

## Use

Copy the `.lua` files into a DFHack install's `hack/scripts/`
directory (a capture/experiment copy, never a save you care about),
then in the DFHack console:

```
osdf-dump-world          one JSON line: tick, weather, flows, jobs
osdf-dump-unit           one JSON line per active unit
osdf-dump-unit 123       one unit by id
```

Every line is prefixed `OSDF-DUMP ` so harness logs can grep it.
Dumpers never write game state; field access is defensive so a
structure revision yields nulls, not a crash mid-experiment.

## Staged-experiment pattern

1. Stage a scenario (arena or pocket fort): one dwarf, one stressor,
   one combat hit, one fluid setup.
2. Dump before, advance a known number of ticks, dump after.
3. Fit the formula to the delta; encode it in OSDF behind a gate
   whose fixtures are the dumped numbers.
4. Re-run the same scenario in OSDF and diff the same fields.

That loop is how VERIFY rows become measured facts. Cite the dump
(tick, scenario, values) in the register when discharging a row.
