# Contributing to OSDF

Thanks for helping build OSDF. It is an unofficial, from-scratch recreation
of classic *Dwarf Fortress* 0.47.05 in Godot. The goal is faithful visual and
mechanical parity with that version, not a redesign and not parity with a
later release.

Please read the [Code of Conduct](CODE_OF_CONDUCT.md),
[Security Policy](SECURITY.md) and [Accessibility](ACCESSIBILITY.md) before
contributing.

## Before you start

- Search existing issues first. For a large change, open an issue before
  writing code so the approach can be agreed before you spend serious time.
- Keep each pull request focused on one problem or system.
- Be explicit about what is proven, what is partial and what remains unknown.
  Do not present an approximation as exact parity.
- Use your own wording and implementation. Do not submit Bay 12 Games code,
  text, fonts, images, music, sound, raw files or other assets. OSDF ships
  without the original game's assets.
- Only submit material you have the right to license under this repository's
  [MIT License](LICENSE).
- If a contribution was substantially produced with AI assistance, say so in
  the pull request and verify the result yourself. The contributor remains
  responsible for the change.

## Running OSDF

You need Godot 4.5 or newer.

```sh
git clone https://github.com/nordicnode/OSDF.git
cd OSDF
godot --path .
```

The current browser build and development tracker are linked from the
[README](README.md).

## Making a change

1. Describe the player-visible behaviour you are changing and the evidence
   for the genuine 0.47.05 behaviour. Cite the source and version where
   possible; do not assume a later-version fact applied in 0.47.05.
2. Fix the root cause in the owning system rather than adding a special case
   in an unrelated screen or caller.
3. Add or strengthen a focused gate in `scripts/verify_*_gate.gd` where the
   behaviour can be asserted exactly. A gate that passes over a known visible
   or mechanical difference needs strengthening, not a weaker assertion.
4. Run the relevant gate and neighbouring gates. For example:

   ```sh
   godot --headless --path . --script scripts/verify_prompt_18_17_gate.gd
   ```

   Replace the script name with the gate for the area you changed. Scenario
   checks can be run with:

   ```sh
   godot --headless --path . --script scripts/osdf_scenario_runner.gd -- <id> <outdir>
   ```

5. For a visual change, compare genuine 0.47.05 and OSDF at the same grid
   size, window size and scale. Inspect the title, strings, placement,
   colours, glyphs, footer and empty space. Include screenshots in the pull
   request when they help, and name every remaining difference honestly.
6. Update documentation when behaviour, controls or contributor workflow
   changes.

## Pull requests

Use the pull request template and include:

- what changed and why;
- the evidence for genuine behaviour;
- exact tests or gates run and their results;
- screenshots for visual changes, where applicable;
- known gaps, partial behaviour and follow-up work;
- any substantial AI assistance.

Small, well-evidenced fixes are welcome. A change may be asked to split into
smaller pull requests if it mixes unrelated systems or makes review and
verification difficult.
