class_name JobNamesFirstDays
extends RefCounted
## Prompt 18.4 sole owner: first-days fixed rows, idle rows,
## casing by surface. Exact evidence viewed decent: ref
## 26-job-list "Construct Building"/"No Job" Title Case on [j];
## ref 53-unit-list "No Job" on [u]; genuine reaction raws
## lowercase [NAME:...] verbatim (18.3 cited). Remaining rows
## candidate interim project-chosen non-classic behind
## VRF-18.4-* rows; deadline before 18.1 missed/carried
## (18.1-18.3 already landed), PARTIAL while open, never pass.
## 18.3 denominator split cited, never recounted; 18.1 list
## anatomy cited; 12.13 cancellation format cited.
const VRF_FIXED := "VRF-18.4-fixed-rows"
const VRF_BOUND := "VRF-18.4-t-fixed-bound"
const VRF_IDLE := "VRF-18.4-idle-rows"
const VRF_CASING := "VRF-18.4-casing-rule"
const VRF_REACTION := "VRF-18.4-reaction-name-form"
## T_fixed unknown interim-bounded [12,300]: lower derived as
## the 12 distinct printed rows, upper candidate ceiling.
## Struck 18.3 bound [3,300] never acceptance.
const T_FIXED_BOUND := [12, 300]
const T_IDLE_BOUND := [5, 50]
const SURFACES: Array[String] = ["cancellation", "j", "u"]
## Exactly 12 candidate rows verbatim. Shares: designation 3,
## hauling 4, other fixed 5; 3+4+5=12. 12 of T_fixed printed.
const FIXED_ROWS: Array[Dictionary] = [
	{"name": "Dig", "share": "designation", "type": "dig"},
	{"name": "Dig Channel", "share": "designation",
		"type": "channel"},
	{"name": "Construct Building", "share": "designation",
		"type": "construct_building"},
	{"name": "Store Item in Stockpile", "share": "hauling",
		"type": "haul"},
	{"name": "Haul Item", "share": "hauling",
		"type": "haul_item"},
	{"name": "Haul Stone", "share": "hauling",
		"type": "haul_stone"},
	{"name": "Haul Wood", "share": "hauling",
		"type": "haul_wood"},
	{"name": "Chop Down Tree", "share": "other",
		"type": "chop_tree"},
	{"name": "Gather Plants", "share": "other",
		"type": "gather_plants"},
	{"name": "Brew Drink", "share": "other",
		"type": "brew_drink"},
	{"name": "Cook Meal", "share": "other",
		"type": "cook_meal"},
	{"name": "Make Craft", "share": "other",
		"type": "make_craft"},
]
const IDLE_ROWS: Array[String] = ["Sleep", "Eat", "Drink",
	"On Break", "No Job"]

static func fixed_rows() -> Array[Dictionary]:
	return FIXED_ROWS.duplicate(true)

static func idle_rows() -> Array[String]:
	return IDLE_ROWS.duplicate()

static func shares() -> Dictionary:
	var s := {"designation": 0, "hauling": 0, "other": 0}
	for r in FIXED_ROWS:
		s[str(r["share"])] = int(s[str(r["share"])]) + 1
	s["printed"] = FIXED_ROWS.size()
	return s

static func print_lines() -> Array[String]:
	return [
		"fixed first-days: 12 of T_fixed, T_fixed unknown" +
			" interim-bounded [12, 300], lower bound derived" +
			" as the 12 distinct printed rows",
		"shares designation 3 + hauling 4 + other 5 = 12",
		"idle: 5 of T_idle, T_idle interim-bounded [5, 50]," +
			" counted in T_idle only",
		"casing: fixed/idle Title Case as rowed, reaction" +
			" raw [NAME:...] verbatim on every surface",
	]

## Job-name slot only; cancellation format/reasons cite
## 12.13/12.22/12.23. No casing normalised either direction
## on any surface. Unknown fixed type returns "" so caller
## follows 18.3 unknown-job rule, cited.
static func render(job: Dictionary, surface: String) -> String:
	if surface not in SURFACES:
		return ""
	if job.has("reaction") or job.has("reaction_name"):
		return str(job.get("reaction_name", ""))
	var idle := str(job.get("idle_status", ""))
	if idle in IDLE_ROWS:
		return idle
	var jtype := str(job.get("type", "")).strip_edges() \
		.to_lower()
	for r in FIXED_ROWS:
		if str(r["type"]) == jtype:
			return str(r["name"])
	return ""

static func validate() -> Array[String]:
	var errs: Array[String] = []
	if FIXED_ROWS.size() != 12: errs.append("fixed count")
	if IDLE_ROWS.size() != 5: errs.append("idle count")
	var seen: Dictionary = {}
	for r in FIXED_ROWS:
		var n := str(r["name"])
		if seen.has(n): errs.append("dup " + n)
		seen[n] = true
		if n in IDLE_ROWS: errs.append("idle in fixed " + n)
	var s := shares()
	if int(s["designation"]) != 3 or int(s["hauling"]) != 4 \
			or int(s["other"]) != 5 \
			or int(s["printed"]) != 12:
		errs.append("shares " + str(s))
	if T_FIXED_BOUND != [12, 300]: errs.append("bound")
	if T_IDLE_BOUND != [5, 50]: errs.append("idle bound")
	return errs
