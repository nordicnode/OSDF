extends RefCounted
## Prompt 19.34 sole owner: stocks count measurement layer --
## internal unit, display unit, conversion, rounding point,
## remainder owner and accumulation bound per counted class.
## 19.23 owns equivalence/merge/split/count units, 19.7
## precision, 19.18 uncertainty form, 70.28 measurement
## template, registers 140.16/444.13: cited, never restated
## or redefined. This insert prints only its rows
## instantiating that template; no rival vocabulary.
## Genuine surface (stocks captures crop-20/21/24, 19.7/11):
## grouped 91 white/red counts, Tab single item rows, no
## fractional marker and no sub-unit display, so none is
## invented -- a veteran would spot either instantly. No
## genuine staging pins classic internal precision, factors
## or rounding, so every factor/rounding/remainder row below
## is candidate interim project-chosen non-classic behind
## VERIFY-36.1-measurement; PARTIAL naming it and 70.28.
## Hazard rulings (candidate interim, VERIFY-flagged):
## quantity created/destroyed by split or merge alone is
## REPAIRED (exact integer internal arithmetic, bound zero);
## a remainder vanishing or duplicating on re-merge is
## REPAIRED (remainder carried inside its stack, combines on
## merge, never destroyed); display rounding feeding back
## into internal quantity is REPAIRED (display is a floor
## derivation only, never written back). None silently
## preserved or silently fixed: these rows are the source.
const Equiv19 = preload("res://scripts/stocks_material_equivalence.gd")
const REGISTER_IDS := ["VERIFY-36.1-measurement"]
const OPEN_IDS := REGISTER_IDS
const TEMPLATE_OWNER := "Prompt 70.28"
# class, counted_as, internal units per display unit,
# display unit, 19.23 category citation. Bulk classes carry
# 100 internal sub-units per display unit interim so a
# remainder below one displayable unit can exist, be carried
# and combine; individual/stacked count whole units exactly.
const CLASSES := {
	"individual_items": {"counted_as": "items", "per": 1,
		"display_unit": "item",
		"citation": "19.23 individual_items categories"},
	"stacked_items": {"counted_as": "items_in_stack", "per": 1,
		"display_unit": "stack unit",
		"citation": "19.23 Ammunition/Seeds/Coins units"},
	"bars": {"counted_as": "bulk", "per": 100,
		"display_unit": "bar",
		"citation": "19.23 Bars category"},
	"cloth": {"counted_as": "bulk", "per": 100,
		"display_unit": "cloth unit",
		"citation": "19.23 Cloth quantity_units"},
	"thread": {"counted_as": "bulk", "per": 100,
		"display_unit": "thread unit",
		"citation": "19.23 Thread quantity_units"},
	"liquids": {"counted_as": "bulk", "per": 100,
		"display_unit": "liquid unit",
		"citation": "19.23 Drinks/Liquid quantity_units"},
	"powder": {"counted_as": "bulk", "per": 100,
		"display_unit": "powder unit",
		"citation": "19.23 Powder quantity_units"},
	"glob": {"counted_as": "bulk", "per": 100,
		"display_unit": "glob unit",
		"citation": "19.23 Glob quantity_units"},
	"sheet": {"counted_as": "bulk", "per": 100,
		"display_unit": "sheet",
		"citation": "19.23 Sheet quantity_units"},
}
const OPERATIONS := ["creation", "merge", "split",
	"partial_consumption", "whole_consumption",
	"transfer_between_containers", "display"]
# Impossible combinations print as impossible, never omitted
# and never inheriting another row's unit or rounding.
const IMPOSSIBLE := {
	"individual_items": ["merge", "split",
		"partial_consumption"],
}
const HAZARDS := [
	["split_merge_creates_or_destroys_quantity", "repaired",
		"exact integer internal arithmetic; split, merge and "
		+ "transfer conserve internal units, bound zero"],
	["remainder_vanishes_or_duplicates_on_remerge", "repaired",
		"remainder carried inside its stack under that stack "
		+ "as owner; remainders combine on merge; a remainder "
		+ "below one display unit is stranded in display only, "
		+ "never destroyed"],
	["display_rounding_feeds_back_into_internal", "repaired",
		"display value is a floor derivation at read time "
		+ "only; it never writes back into internal quantity"],
]
static func class_names() -> Array:
	var out := CLASSES.keys()
	out.sort()
	return out
static func _row(cls: String, op: String) -> Dictionary:
	var c: Dictionary = CLASSES[cls]
	var per := int(c["per"])
	var impossible: bool = op in IMPOSSIBLE.get(cls, [])
	return {
		"class": cls, "operation": op,
		"counted_as": str(c["counted_as"]),
		"impossible": impossible,
		# Prompt 70.28 tuple, cited never redefined:
		"quantity": "internal integer units of " + cls,
		"internal_unit_precision": "1/" + str(per) + " "
			+ str(c["display_unit"]) + " interim",
		"display_unit": str(c["display_unit"]),
		"conversion_factor": str(per) + "/1 internal per "
			+ "display, exact rational interim",
		"rounding_point_direction": "floor at display "
			+ "derivation only; split/merge/consume exact "
			+ "in internal units, no rounding",
		"remainder_owner": "the stack carrying it; combines "
			+ "on merge, never destroyed, never returned "
			+ "to a pool",
		"accumulation_error_bound": "internal error 0 over "
			+ "any split/consume/re-merge cycle; displayed "
			+ "count differs from internal by less than 1 "
			+ "display unit",
		"consumer_reading_form": consumer_form(cls),
		"verify_row": REGISTER_IDS[0],
		"template_owner": TEMPLATE_OWNER,
		"label": "candidate interim project-chosen "
			+ "non-classic",
		"citation": str(c["citation"]),
	}
static func census() -> Array:
	var out := []
	for cls in class_names():
		for op in OPERATIONS:
			out.append(_row(cls, op))
	return out
static func tuple_for(cls: String, op: String) -> Dictionary:
	if not CLASSES.has(cls) or op not in OPERATIONS:
		return {}
	return _row(cls, op)
static func hazards() -> Array:
	return HAZARDS.duplicate(true)
# Consumer reading forms: stocks row/total show the floored
# display derivation in the row's own unit (never a stack
# count where an item count is promised, 19.23 cited);
# manager reads displayed precision count (19.18 cited);
# kitchen/trade/job consumers read true internal quantity.
static func consumer_form(_cls: String) -> String:
	return ("stocks row/total/warning: display unit floored, "
		+ "no fractional marker (none on genuine surface); "
		+ "manager: displayed form (19.18 cited); "
		+ "kitchen/trade/job: internal form exact")
static func per(cls: String) -> int:
	if not CLASSES.has(cls):
		return 0
	return int(CLASSES[cls]["per"])
# Display derivation only: floor, remainder stays internal.
static func display_value(cls: String, internal: int) -> int:
	var p := per(cls)
	if p <= 0 or internal < 0:
		return -1
	return internal / p
static func display_remainder(cls: String,
		internal: int) -> int:
	var p := per(cls)
	if p <= 0 or internal < 0:
		return -1
	return internal % p
static func _refuse(reason: String) -> Dictionary:
	return {"ok": false, "reason": reason}
static func split_stack(cls: String, internal: int,
		take_internal: int) -> Dictionary:
	if not CLASSES.has(cls):
		return _refuse("unknown_class")
	if "split" in IMPOSSIBLE.get(cls, []):
		return _refuse("impossible_split_individual")
	if internal < 0 or take_internal < 0 \
			or take_internal > internal:
		return _refuse("bad_quantity")
	return {"ok": true, "taken": take_internal,
		"remaining": internal - take_internal,
		"conserved": take_internal
			+ (internal - take_internal) == internal}
static func split_display(cls: String, internal: int,
		take_display: int) -> Dictionary:
	if take_display < 0:
		return _refuse("bad_quantity")
	return split_stack(cls, internal, take_display * per(cls))
static func merge_stacks(cls: String, a: int, b: int) \
		-> Dictionary:
	if not CLASSES.has(cls):
		return _refuse("unknown_class")
	if "merge" in IMPOSSIBLE.get(cls, []):
		return _refuse("impossible_merge_individual")
	if a < 0 or b < 0:
		return _refuse("bad_quantity")
	return {"ok": true, "merged": a + b,
		"display": display_value(cls, a + b),
		"remainder": display_remainder(cls, a + b)}
static func consume(cls: String, internal: int,
		amount_internal: int, whole: bool = false) \
		-> Dictionary:
	if not CLASSES.has(cls):
		return _refuse("unknown_class")
	if not whole and "partial_consumption" \
			in IMPOSSIBLE.get(cls, []):
		return _refuse("impossible_partial_individual")
	if internal < 0 or amount_internal < 0 \
			or amount_internal > internal:
		return _refuse("bad_quantity")
	if whole and amount_internal != internal:
		return _refuse("whole_consumption_must_take_all")
	return {"ok": true, "consumed": amount_internal,
		"remaining": internal - amount_internal}
static func transfer(cls: String, internal: int,
		amount_internal: int) -> Dictionary:
	# Container change only: quantity neither created nor
	# destroyed, remainder travels with the moved portion.
	var s := split_stack(cls, internal, amount_internal)
	if cls == "individual_items":
		if internal < 0 or amount_internal < 0 \
				or amount_internal > internal:
			return _refuse("bad_quantity")
		s = {"ok": true, "taken": amount_internal,
			"remaining": internal - amount_internal}
	if not bool(s.get("ok", false)):
		return s
	return {"ok": true, "moved": int(s["taken"]),
		"remaining": int(s["remaining"]),
		"conserved": int(s["taken"])
			+ int(s["remaining"]) == internal}
static func validate() -> Array:
	var errs := []
	var rows := census()
	if rows.size() != CLASSES.size() * OPERATIONS.size():
		errs.append("census size")
	var seen := {}
	for r in rows:
		var key := str(r["class"]) + "/" + str(r["operation"])
		if seen.has(key):
			errs.append("duplicate row " + key)
		seen[key] = true
		for k in ["quantity", "internal_unit_precision",
				"display_unit", "conversion_factor",
				"rounding_point_direction",
				"remainder_owner",
				"accumulation_error_bound",
				"consumer_reading_form", "verify_row",
				"counted_as", "label"]:
			if str(r.get(k, "")) == "":
				errs.append("tuple missing " + k + " " + key)
		if str(r["verify_row"]) != REGISTER_IDS[0]:
			errs.append("verify row " + key)
	for cls in class_names():
		if per(cls) <= 0:
			errs.append("per " + cls)
		# Conservation spot-proof per class from rows alone:
		# split then re-merge restores exactly, remainder
		# included, at a sub-display boundary.
		if "split" not in IMPOSSIBLE.get(cls, []):
			var start := per(cls) * 2 + per(cls) / 2
			var s := split_stack(cls, start, per(cls) / 2)
			var m := merge_stacks(cls, int(s["taken"]),
				int(s["remaining"]))
			if int(m["merged"]) != start:
				errs.append("conservation " + cls)
	for h in HAZARDS:
		if str(h[1]) not in ["repaired", "faithful_preserved"]:
			errs.append("hazard ruling " + str(h[0]))
	# 19.23 citation sanity: quantity categories it names
	# are bulk/stacked here, never silently item-counted.
	if Equiv19.count_unit("Thread") != "quantity_units":
		errs.append("19.23 citation drift")
	return errs
