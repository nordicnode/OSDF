class_name UnitListRows
extends RefCounted
## Prompt 17.2 sole owner: [u] rows, order, landings.
## Exact evidence, genuine 0.47.05 captures viewed decent-sized
## (~/workspace/df-recreation/unitlist-capture/, mature siege fort):
## Citizens ref53: "Name, Profession" profession colour, "No Job"
## yellow. Pets: "Stray Kitten (Tame)" / named "Name, Cat (Tame)",
## status "Tame" blue. Others: "Human Axeman Corpse" profession
## colour, status "Undead" grey. Dead/Missing: "Deceased" magenta,
## "Missing" grey, footer all grey except m Manager. z on Others
## lands in v View Units mode on the unit (g/i/p/w/z footer), map
## centred -- not centre-only, not look mode. No mood glyph on any
## captured tab. Row order display-only (16.2 tie-break cited).
const VRF_OTHERS := "VRF-17.2-others-suborder"
const VRF_VISITOR := "VRF-17.2-visitor-wild-rows"
const VRF_SELECTION := "VRF-17.2-selection-lifetime"
const VRF_BLAND := "VRF-17.2-b-landing"
const FOOTER := [["v","View Unit"],["z","Go to Unit"],["b","Go to Bld"],
	["m","Manager"],["x","Remove Worker"],["r","Set Job Repeat"],
	["j","View Job"],["s","Suspend Job"],["c","Cancel Job"]]

static func is_unspotted(c: Dictionary) -> bool:
	# Round-20 b-C24: unspotted ambushers/thieves/snatchers and
	# unrevealed cavern creatures excluded until spotted (135.2).
	if bool(c.get("spotted", false)):
		return false
	if bool(c.get("hidden", false)) or bool(c.get("ambushing", false)):
		return true
	var role := str(c.get("role", c.get("faction", "")))
	return role in ["ambusher", "thief", "snatcher"] and not bool(c.get("revealed_to_fortress", false))

static func visible_other(c: Dictionary, tile_revealed: bool) -> bool:
	return tile_revealed and not is_unspotted(c)

static func status(c: Dictionary, tab: int) -> String:
	if tab == 3:
		return "Missing" if bool(c.get("missing", false)) and not bool(c.get("deceased", false)) else "Deceased"
	if tab == 1:
		var tr := str(c.get("training_level", ""))
		return tr if not tr.is_empty() else "Tame"
	if tab == 2:
		if bool(c.get("undead", false)) or str(c.get("state", "")) == "Undead":
			return "Undead"
		# Interim visitor/invader/wild forms behind VRF_VISITOR.
		if bool(c.get("hostile", false)) or str(c.get("faction", "")) == "invader":
			return "Hostile"
		if str(c.get("faction", "")) in ["visitor", "guest"]:
			return "Guest"
		return "Wild"
	# Cascade terminal forms (17.3 a-C11): never rendered merely stressed.
	if bool(c.get("berserk", false)): return "Berserk"
	if bool(c.get("melancholy", false)): return "Melancholy"
	if bool(c.get("catatonic", false)): return "Catatonic"
	var state := str(c.get("state", ""))
	if state.is_empty() or state == "Idle":
		# Audit #5 / audit3 fresh genuine: idle child plays, not No Job.
		return "Play Make Believe" if bool(c.get("child", false)) else "No Job"
	return state

## Status colour names; renderer maps to CP437. Captured exact:
## No Job yellow, Tame blue, Undead grey, Deceased magenta,
## Missing grey. Working-job colour interim yellow.
static func status_colour(c: Dictionary, tab: int) -> String:
	match status(c, tab):
		"Deceased": return "magenta"
		"Missing", "Undead": return "grey"
		"Berserk": return "red"
		"Melancholy", "Catatonic": return "blue"
		"Tame": return "blue"
		"No Job": return "yellow"
		# Audit #5 genuine units: Sleep/working status cyan, No Job yellow.
		_: return "cyan"

## Left row text from base name + profession/species label.
## Pets captured: stray form carries (Tame) suffix, named form
## "Name, Cat (Tame)". Citizens "Name, Profession" (ref53).
static func left_text(c: Dictionary, tab: int, base_name: String, prof: String) -> String:
	var left := base_name
	if not prof.is_empty() and not left.ends_with(", " + prof) and left != prof:
		left = "%s, %s" % [left, prof]
	if tab == 1 and not left.ends_with("(Tame)"):
		left += " (Tame)"
	if tab == 3 and bool(c.get("tame", false)) and not left.ends_with("(Tame)"):
		left += " (Tame)"
	return left

## Per-category selection: remembered within an opening (17.1),
## lifetime across reopen/save interim behind VRF_SELECTION.
## Dead/departed selected target resolves by clamp, never phantom.
static func resolve_selection(sel: Dictionary, tab: int, count: int) -> int:
	if count <= 0:
		return 0
	return clampi(int(sel.get(tab, 0)), 0, count - 1)

static func z_landing() -> String:
	return "view_units"  # captured exact, see header

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FOOTER.size() != 9: errs.append("footer")
	if status({}, 0) != "No Job": errs.append("no job")
	if status({"child": true}, 0) != "Play Make Believe": errs.append("child play")
	if status_colour({}, 0) != "yellow": errs.append("no job colour")
	if status_colour({"state": "Sleep"}, 0) != "cyan": errs.append("sleep colour")
	if status({"deceased": true}, 3) != "Deceased": errs.append("deceased")
	if status({"missing": true}, 3) != "Missing": errs.append("missing")
	if status({}, 1) != "Tame": errs.append("tame")
	if status({"undead": true}, 2) != "Undead": errs.append("undead")
	return errs
