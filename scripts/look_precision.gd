class_name LookPrecision
extends RefCounted
## Prompt 15.6 sole owner: look-row precision classification.
## Genuine pins (d_init.txt 0.47.05): ENGRAVINGS_START_OBSCURED:NO
## :271, SHOW_IMP_QUALITY:YES :276, SHOW_FLOW_AMOUNTS:NO :280,
## SHOW_ALL_HISTORY_IN_DWARF_MODE:YES :284. Staged genuine scene
## look-precision-identity (PASS 26/0, discharge batch 28): panel
## fluid row is exact "Water [n/7]" at depths 1/2/3/7 with
## SHOW_FLOW_AMOUNTS off AND on (depth 0: no row) -- that option
## gates the map glyph (digit vs wave), not panel text. Imp
## quality: SHOW_IMP_QUALITY on adds outer quality marks
## (glyph codes 15,174,15..15,175,15), off inner only
## (174,15..15,175). Engraving/history panel text unproven (no
## engraving fixture in base save) -- PARTIAL naming
## VRF-15.6-look-precision for those rows only.
## Host 15.5 disclosure cited, band boundaries cite owners, none
## restated. No rival look/fluid/container register.
const CONFIG_DEFAULTS := {
	"show_flow_amounts": false,
	"show_imp_quality": true,
	"engravings_start_obscured": false,
	"show_all_history": true,
}
# row, config_key ("" = config-independent), class when on, class
# when off / default class, boundary owner cited not restated.
const ROWS := [
	{"row": "fluid_depth", "config": "", "on": "exact", "off": "exact", "owner": "15.4/15.5"},
	{"row": "fluid_map_glyph", "config": "show_flow_amounts", "on": "exact", "off": "banded", "owner": "15.4/15.5"},
	{"row": "improvement_quality", "config": "show_imp_quality", "on": "exact", "off": "qualitative", "owner": "15.4"},
	{"row": "engraving_image", "config": "engravings_start_obscured", "on": "qualitative", "off": "exact", "owner": "15.5"},
	{"row": "engraving_history", "config": "show_all_history", "on": "exact", "off": "qualitative", "owner": "15.5"},
	{"row": "temperature", "config": "", "on": "qualitative", "off": "qualitative", "owner": "15.5"},
	{"row": "contaminant_coverage", "config": "", "on": "banded", "off": "banded", "owner": "15.5"},
	{"row": "container_count", "config": "", "on": "exact", "off": "exact", "owner": "15.5"},
	{"row": "wear_damage", "config": "", "on": "exact", "off": "exact", "owner": "15.4"},
	{"row": "tile_material", "config": "", "on": "exact", "off": "exact", "owner": "15.5"},
	{"row": "creature_name", "config": "", "on": "exact", "off": "exact", "owner": "15.4"},
]
const KNOWLEDGE_STATES := ["unrevealed", "remembered", "observed", "reported"]
# Side-channels: ordering/presence/absence must not encode exact
# values past classification; deliberate exceptions printed.
const SIDE_CHANNELS := [
	{"channel": "row_ordering", "rule": "printed section order, never sorted by hidden exact value"},
	{"channel": "row_presence", "rule": "presence threshold is the row classification itself, no unprinted threshold"},
	{"channel": "row_absence", "rule": "absent row teaches nothing beyond classification"},
	{"channel": "container_count", "rule": "deliberate exception: exact count, entitlement cited 15.5"},
]
static func classify(row: String, config: Dictionary) -> String:
	for r in ROWS:
		if r["row"] == row:
			if r["config"] == "":
				return r["on"]
			var on: bool = config.get(r["config"], CONFIG_DEFAULTS[r["config"]])
			return r["on"] if on else r["off"]
	return "unclassified"
static func render_fluid(depth: int, _config: Dictionary) -> String:
	# Genuine panel row exact either config state: "Water [3/7]";
	# depth 0 absent. SHOW_FLOW_AMOUNTS gates map glyph only.
	if depth <= 0:
		return ""
	return "[%d/7]" % depth
static func render_fluid_glyph(depth: int, config: Dictionary) -> String:
	if depth <= 0:
		return ""
	if classify("fluid_map_glyph", config) == "exact":
		return str(depth)
	return "wave"
static func render_improvement(name: String, config: Dictionary) -> String:
	# Genuine: imp-on outer quality marks, imp-off inner only.
	if classify("improvement_quality", config) == "exact":
		return "☼«☼" + name + "☼»☼"
	return "«☼" + name + "☼»"
static func render_temperature(exact_degrees: int) -> String:
	return "warm" if exact_degrees > 10000 else "cool"
static func remembered_value(stale: String, _current_exact: String) -> String:
	# Remembered subjects never refresh exact current values.
	return stale
static func validate() -> Array:
	var e: Array = []
	if ROWS.size() != 11: e.append("rows")
	if SIDE_CHANNELS.size() != 4: e.append("side channels")
	if KNOWLEDGE_STATES.size() != 4: e.append("knowledge")
	for r in ROWS:
		for state in [true, false]:
			var cfg := {}
			if r["config"] != "": cfg[r["config"]] = state
			if classify(r["row"], cfg) not in ["exact", "banded", "qualitative"]:
				e.append("unclassified " + r["row"])
	if classify("fluid_depth", {}) != "exact": e.append("flow panel default")
	if classify("fluid_depth", {"show_flow_amounts": true}) != "exact": e.append("flow panel on")
	if classify("fluid_map_glyph", {}) != "banded": e.append("flow glyph default")
	if classify("fluid_map_glyph", {"show_flow_amounts": true}) != "exact": e.append("flow glyph on")
	if classify("improvement_quality", {}) != "exact": e.append("imp default")
	if render_fluid(5, {}) != "[5/7]": e.append("fluid panel exact default")
	if render_fluid(5, {"show_flow_amounts": true}) != "[5/7]": e.append("fluid panel exact on")
	if render_fluid_glyph(5, {}) != "wave": e.append("fluid glyph banded default")
	if render_fluid_glyph(5, {"show_flow_amounts": true}) != "5": e.append("fluid glyph exact on")
	if render_improvement("steel short sword", {}) != "☼«☼steel short sword☼»☼": e.append("imp on marks")
	if render_improvement("steel short sword", {"show_imp_quality": false}) != "«☼steel short sword☼»": e.append("imp off marks")
	if render_fluid(0, {"show_flow_amounts": true}) != "": e.append("fluid zero boundary")
	if render_temperature(12000).contains("12000"): e.append("temp leak")
	if remembered_value("3/7", "7/7") != "3/7": e.append("remembered refresh")
	if classify("no_such_row", {}) != "unclassified": e.append("unknown row")
	return e
