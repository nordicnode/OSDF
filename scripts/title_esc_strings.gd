class_name TitleEscStrings
extends RefCounted
## Prompt 10.5 sole owner: title/Esc/About/version candidate interim tables.
## All candidate/project-chosen/non-classic behind VRF-10.5 rows. Live screens
## screenshot-verified vs 0.47.05 captures differ in places (Continue row,
## Esc wording, About body); those conflicts are PARTIAL legs, not silently
## regressed to candidates. Consumers cite row IDs, never restate tables.
const VERSION_STRING := "Version 0.47.05"
const TITLE_ROWS: Array[String] = ["Continue Playing","Start Playing","Create New World!","Design New World with Advanced Parameters","Object Testing Arena","About DF","Quit"]
const ESC_FORTRESS: Array[String] = ["Continue Playing","Save and Continue Playing","Save and Return to Title","Abandon your fortress","Retire your fortress","Key Bindings","Music","Export Local Image"]
const ESC_ADVENTURE: Array[String] = ["Continue Playing","Save and Continue Playing","Save and Return to Title","Retire your adventurer","Key Bindings","Music","Export Local Image"]
const ABOUT_LINES: Array[String] = ["Dwarf Fortress",VERSION_STRING,"","Build a fortress, manage its dwarves,","and watch its history unfold.",""]
const ARENA_INTERIM := "greyed/absent candidate until arena prompts send; never unspecified route [VRF-10.5-arena-entry-interim]"
# Width budgets: centred left = floor((cols-width)/2), odd leftover right.
static func width_of(s: String) -> int: return s.length()
static func centred_left(cols: int, s: String) -> int: return maxi(0, (cols - s.length()) / 2)
static func fits(cols: int, s: String) -> bool: return s.length() <= cols
# Suffix tuple: label width + suffix maximum, suffix clips first.
const SUFFIX_MAX := 16
static func render_suffixed(label: String, suffix: String, budget: int) -> String:
	var suf := suffix.substr(0, SUFFIX_MAX)
	var room := budget - label.length()
	if room <= 0: return label.substr(0, budget)
	return label + suf.substr(0, room)
# Time rows: as-of menu open, in-game tick/date only, never wall clock.
static func time_snapshot(in_game_tick: int, in_game_date: String) -> Dictionary:
	return {"as_of_tick": in_game_tick, "date": in_game_date, "clock": "in-game", "frozen": true}
# Failure rows paired with ruled destination (candidate interim).
const FAILURE_ROWS := {
	"save_failed": {"text": "Save failed.", "destination": "back_to_game"},
	"abandon_failed": {"text": "Abandon failed.", "destination": "back_to_game"},
	"continue_vanished": {"text": "That world is no longer available.", "destination": "title"},
}
static func counts() -> Dictionary:
	return {"title": TITLE_ROWS.size(), "esc_fortress": ESC_FORTRESS.size(), "esc_adventure": ESC_ADVENTURE.size(), "about": ABOUT_LINES.size(), "version": 1}
