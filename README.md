<p align="center">
  <img src="logo.png" alt="OSDF logo" width="220">
</p>

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="title-dark.svg">
    <img src="title-light.svg" alt="OSDF: Open Source Dwarf Fortress" width="600">
  </picture>
</p>
<p align="center">Strike the earth. Again. In the open.</p>

---

OSDF is a from-scratch, open-source recreation of classic *Dwarf Fortress*
(0.47.05) in the Godot engine - ASCII/CP437 rendering, keyboard-first,
fortress, legends and adventure modes, rebuilt system by system against the
original's behaviour.

It is **early and unfinished**: the interface, rendering and simulation
foundations are in and growing daily, but this is not yet a complete game.
Expect rough edges, missing systems, and dwarves with more enthusiasm than
sense.

## Play it in your browser

**[Play OSDF](https://nordicnode.github.io/OSDF/)** — the current build,
rebuilt automatically whenever this repo changes. Development progress:
[tracker](https://nordicnode.github.io/OSDF/tracker.html) ·
[stats](https://nordicnode.github.io/OSDF/stats.html).

## Run it

You need [Godot 4.5+](https://godotengine.org/download).

```sh
git clone https://github.com/nordicnode/OSDF.git
cd OSDF
godot --path .
```

Classic keys work as you'd expect: `b` building, `d` designations, `k` look,
`u` unit list, `j` jobs, `a` announcements, `r` reports, `Tab` cycles the
screen arrangement, `Space` pause/resume, `.` one-step, `<` / `>` change
z-level, mouse wheel zooms, `Esc` options.

## A note on assets

No Bay 12 Games assets are included in this repository. The original game's
font sheets, bundled TrueType font, intro movie frames, music and raw
configuration files are deliberately excluded (see `.gitignore`); the code
falls back to built-in defaults where it can. Bring your own legally obtained
copies if you want the exact original look locally.

## Disclaimer

OSDF is an unofficial fan recreation. It is not affiliated with, endorsed by,
or connected to Bay 12 Games or Tarn Adams. *Dwarf Fortress* is their work -
go play the original, it's free and it's a masterpiece:
[bay12games.com/dwarves](https://www.bay12games.com/dwarves/)

## Community

Contributions are welcome. Please read the
[Contributing guide](CONTRIBUTING.md) and
[Code of Conduct](CODE_OF_CONDUCT.md) first. Security reports follow the
[Security Policy](SECURITY.md), and known barriers and reporting guidance are
in [Accessibility](ACCESSIBILITY.md).

## License

Code is released under the [MIT License](LICENSE). Bundled Noto fonts are
under the SIL Open Font License (see `assets/fonts/OFL.txt`).
