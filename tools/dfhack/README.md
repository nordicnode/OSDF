# DFHack staged-experiment dumpers

Read-only ground-truth state dumpers for measuring hidden DF 0.47.05
formulas (stress, wounds, needs, weather, fluids) instead of guessing
them. Written for OSDF, MIT.

**Validated live 2026-12-19** against genuine DF v0.47.05 +
DFHack 0.47.05-r8 on an expendable copy with a staged clean-base
fort (see "Validated invocation" below for the exact run and the
values read back). Field names that were wrong in the first draft
are corrected and noted in each script; `check_dump.py` fails loudly
if a promised field goes missing again.

## Use

Copy the `.lua` files into a DFHack install's `hack/scripts/`
directory (a capture/experiment copy, never a save you care about),
then in the DFHack console or via `dfhack-run`:

```
osdf-dump-world          one JSON block: tick, weather, flows, jobs
osdf-dump-unit           one JSON block per active unit
osdf-dump-unit 123       one unit by id
osdf-dump-tile x y z     one tile: type, flow, temperature, flags
```

Every block is prefixed `OSDF-DUMP ` so harness logs can grep it.
Dumpers never write game state; field access is defensive so a
structure revision yields absent fields, not a crash mid-experiment
— which is exactly why every dump must pass `check_dump.py` before
it is cited as ground truth:

```
python3 check_dump.py dump-world.txt dump-units.txt dump-tile.txt
```

DF names come back in CP437 bytes, not UTF-8; read dump files as
latin-1 and decode names through CP437 if you need the glyphs.

## Validated invocation (2026-12-19)

Expendable copy of the DF install (saves excluded), clean-base save
copied in, own Xvfb display and RPC port so nothing else is touched:

```
rsync -a --exclude 'data/save/*' <df_47_05>/ experiment/df/
cp -r <clean-base-save> experiment/df/data/save/region2-00125-04-01
# experiment/df/dfhack-config/remote-server.json -> {"port": 5021}
cp tools/dfhack/osdf-dump-*.lua experiment/df/hack/scripts/
Xvfb :121 -screen 0 1024x768x24 &
cd experiment/df
DISPLAY=:121 TERM=xterm SDL_VIDEODRIVER=x11 DFHACK_PORT=5021 ./dfhack &
DFHACK_PORT=5021 ./dfhack-run lua 'print(dfhack.getDFVersion(), dfhack.getDFHackVersion())'
#   -> v0.47.05 linux64   0.47.05-r8
DFHACK_PORT=5021 ./dfhack-run load-save region2-00125-04-01
DFHACK_PORT=5021 ./dfhack-run osdf-dump-world
DFHACK_PORT=5021 ./dfhack-run osdf-dump-unit
DFHACK_PORT=5021 ./dfhack-run osdf-dump-tile 97 95 175
```

Values read back from the staged fort (paused on load): year 125,
tick 101323, 37 active units, 1285 items, 5 jobs, map
192x192x197, weather grid 23 rain / 2 clear, last announcement
"It is now summer." at tick 100800. Unit 5407 (Miner) at
(97,95,175): stress_level 286, blood 7320, 50 facets, 22 needs.
Tile (97,95,175): tiletype 394 "light grass", flow_size 0,
temperature_1 = temperature_2 = 10041. Unpausing for 6 s advanced
the tick 101323 -> 101925 (~100 FPS) and re-pausing stuck; two
unit dumps taken while paused were byte-identical. Kill only the
PIDs you started, after checking `/proc/<pid>/cwd`; DF ignores
SIGTERM, and a bare `pkill Dwarf_Fortress` would kill every DF.

## Staged-experiment pattern

1. Stage a scenario (arena or pocket fort): one dwarf, one stressor,
   one combat hit, one fluid setup.
2. Dump before, advance a known number of ticks, dump after.
3. Fit the formula to the delta; encode it in OSDF behind a gate
   whose fixtures are the dumped numbers.
4. Re-run the same scenario in OSDF and diff the same fields.

That loop is how VERIFY rows become measured facts. Cite the dump
(tick, scenario, values) in the register when discharging a row.
