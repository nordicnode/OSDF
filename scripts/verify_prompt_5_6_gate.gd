extends SceneTree
## Prompt 5.6 gate PASS PARTIAL: state x surface
## census, knowledge-predicate fields, secret-state
## invariance before discovery on every surface,
## cover colour rule, flash spatial/membership
## conditions, flip and no-residual legs, hazards.
const Owner := preload(
	"res://scripts/state_disclosure_colours.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 115, "census 23x5=115")
	for r in rows:
		for k in ["entity_event", "knower", "surface",
				"timing_trigger", "grade",
				"as_of_staleness", "naming_form",
				"entitlement_before_discovery",
				"entitlement_after_discovery",
				"cover_profession_rule",
				"flash_conditions",
				"unit_list_category", "flip_rule",
				"surface_asymmetry", "query_route",
				"accessibility", "verify", "label"]:
			check(r.has(k) and str(r[k]) != "",
				"tuple " + k)
		check(r["verify"] == Owner.VERIFY_ROW, "verify")
		check("interim" in r["label"], "label interim")
	check(Owner.row("bogus", "map").is_empty(),
		"unknown state refused")
	check(Owner.row("vampire", "bogus").is_empty(),
		"unknown surface refused")
	# Secret invariance: undiscovered vampire, alias
	# visitor, werebeast human form, accused innocent:
	# varying true colour changes nothing, any surface.
	for state in Owner.SECRET_STATES:
		for surface in Owner.SURFACES:
			var a: Dictionary = Owner.presentation(
				state, surface, false, 7, 1, true, true)
			var b: Dictionary = Owner.presentation(
				state, surface, false, 7, 13, true, true)
			check(a == b, "secret invariant " + state)
			check(a["colour"] == 7, "cover colour")
			check(a["colour_source"]
				== "cover_profession", "cover source")
			check(not a["flash"], "no secret flash")
			check(a["naming"] == "cover", "cover naming")
	# No state flash before flip for any state.
	for state in Owner.STATES:
		for surface in Owner.SURFACES:
			var p: Dictionary = Owner.presentation(
				state, surface, false, 7, 13, true, true)
			check(not p["flash"],
				"no pre-flip flash " + state)
			check(p["colour"] == 7,
				"profession colour pre-flip " + state)
	# Flip: after discovery state colour shows; flash
	# only map+revealed or unit_list+known membership.
	for state in Owner.STATES:
		if state == "default_no_state":
			continue
		var m: Dictionary = Owner.presentation(
			state, "map", true, 7, 13, true, false)
		check(m["colour"] == 13 and m["flash"],
			"map flip revealed " + state)
		var sealed: Dictionary = Owner.presentation(
			state, "map", true, 7, 13, false, true)
		check(not sealed["flash"],
			"no flash through wall " + state)
		var u: Dictionary = Owner.presentation(
			state, "unit_list", true, 7, 13, false, true)
		check(u["flash"], "unit list known " + state)
		var unknown: Dictionary = Owner.presentation(
			state, "unit_list", true, 7, 13, true, false)
		check(not unknown["flash"],
			"unit list unknown no flash " + state)
		for surface in ["look", "view_unit_header",
				"announcement"]:
			var q: Dictionary = Owner.presentation(
				state, surface, true, 7, 13, true, true)
			check(not q["flash"],
				"no flash surface " + surface)
	# Default row never flashes, profession colour.
	var d: Dictionary = Owner.presentation(
		"default_no_state", "map", true, 7, 13, true, true)
	check(d["colour"] == 7 and not d["flash"],
		"default row")
	# Genuine categories pinned.
	check("Dead/Missing" in Owner.category("dead"),
		"dead category genuine")
	check("Dead/Missing" in Owner.category("missing"),
		"missing category genuine")
	check("Others" in Owner.category("visitor"),
		"visitor category genuine")
	check(Owner.hazards().size() == 5, "hazards 5")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim",
			"hazard labelled interim")
	if fails == 0:
		print("verify_prompt_5_6_gate PASS PARTIAL ",
			Owner.VERIFY_ROW)
	else:
		print("verify_prompt_5_6_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
