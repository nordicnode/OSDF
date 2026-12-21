class_name LookPrecision
extends RefCounted
## Prompt 15.6 sole owner: look-row precision classification.
## Genuine pins (d_init.txt 0.47.05): ENGRAVINGS_START_OBSCURED:NO
## :271, SHOW_IMP_QUALITY:YES :276, SHOW_FLOW_AMOUNTS:NO :280,
## SHOW_ALL_HISTORY_IN_DWARF_MODE:YES :284. Config tokens/defaults
## pinned; per-row classification interim candidate project-chosen
## non-classic behind VRF-15.6-look-precision. PARTIAL naming it.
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
	{"row": "fluid_depth", "config": "show_flow_amounts", "on": "exact", "off": "banded", "owner": "15.4/15.5"},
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
static func render_fluid(depth: int, config: Dictionary) -> String:
	# Boundary inclusivity interim: depth 0 absent, 1-7 shown;
	# exact numeral only when SHOW_FLOW_AMOUNTS on.
	if depth <= 0:
		return ""
	if classify("fluid_depth", config) == "exact":
		return "%d/7" % depth
	return "fluid"
static func render_temperature(exact_degrees: int) -> String:
	return "warm" if exact_degrees > 10000 else "cool"
static func remembered_value(stale: String, _current_exact: String) -> String:
	# Remembered subjects never refresh exact current values.
	return stale
static func validate() -> Array:
	var e: Array = []
	if ROWS.size() != 10: e.append("rows")
	if SIDE_CHANNELS.size() != 4: e.append("side channels")
	if KNOWLEDGE_STATES.size() != 4: e.append("knowledge")
	for r in ROWS:
		for state in [true, false]:
			var cfg := {}
			if r["config"] != "": cfg[r["config"]] = state
			if classify(r["row"], cfg) not in ["exact", "banded", "qualitative"]:
				e.append("unclassified " + r["row"])
	if classify("fluid_depth", {}) != "banded": e.append("flow default")
	if classify("fluid_depth", {"show_flow_amounts": true}) != "exact": e.append("flow on")
	if classify("improvement_quality", {}) != "exact": e.append("imp default")
	if render_fluid(5, {}).contains("5"): e.append("fluid exact leak default")
	if render_fluid(5, {"show_flow_amounts": true}) != "5/7": e.append("fluid exact on")
	if render_fluid(0, {"show_flow_amounts": true}) != "": e.append("fluid zero boundary")
	if render_temperature(12000).contains("12000"): e.append("temp leak")
	if remembered_value("3/7", "7/7") != "3/7": e.append("remembered refresh")
	if classify("no_such_row", {}) != "unclassified": e.append("unknown row")
	return e
