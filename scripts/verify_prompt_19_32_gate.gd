extends SceneTree
## Prompt 19.32 gate PARTIAL naming VERIFY-34.13-scale.
## Marked items in each locus moved across every boundary
## both directions; counted set enumerated item by item so
## leaks/duplication are detectable.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_spatial_temporal_grain.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 30:
		fails += 1; print("census ", O.census().size())
	# Unreachable rows printed absent, not omitted.
	var abs_row: Dictionary = O.row_for("other_site",
		"arriving_from_transit")
	if abs_row["reachable"] or not str(
			abs_row["representation_after"]).begins_with("absent"):
		fails += 1; print("absent row ", abs_row)
	if not O.row_for("nope", "entering_embark").is_empty():
		fails += 1; print("unknown class accepted")
	# Marked fixture: one locus each.
	var state := {
		"loaded_embark": [
			{"id": 1, "kind": "bar", "material": "iron",
				"stack_count": 4},
			{"id": 2, "kind": "bar", "material": "iron",
				"forbidden": true, "stack_count": 3}],
		"in_transit": [
			{"id": 3, "kind": "bar", "material": "iron",
				"stack_count": 5}],
		"caravan_goods": [
			{"id": 4, "kind": "cloth", "material": "wool",
				"on_embark": true, "stack_count": 6},
			{"id": 5, "kind": "cloth", "material": "wool",
				"on_embark": false, "stack_count": 7}],
		"abstract_site_pool": [
			{"kind": "bar", "material": "copper",
				"pool_count": 10}],
		"other_site": [
			{"kind": "bar", "material": "tin",
				"pool_count": 8}],
	}
	var a0: Dictionary = O.audit(state)
	if a0["units"] != 43 or a0["duplicated"]:
		fails += 1; print("audit0 ", a0)
	# Counted: white 4, red 3 forbidden + 6 caravan-on-embark.
	# Transit 5, pool 10, other-site 8, caravan-off 7 excluded.
	var c0: Dictionary = O.counted_units(state)
	if c0 != {"white": 4, "red": 9, "total": 13}:
		fails += 1; print("counted0 ", c0)
	# Arrival: transit -> embark, now counted, conserved,
	# never in two loci.
	var m1: Dictionary = O.move(state, 3, "loaded_embark")
	if not m1["ok"] or not m1["conserved"]:
		fails += 1; print("arrive ", m1)
	if O.counted_units(state)["white"] != 9:
		fails += 1; print("counted after arrival ",
			O.counted_units(state))
	# Leaving / entering transit both directions.
	if not O.move(state, 3, "in_transit")["ok"]:
		fails += 1; print("leave failed")
	if O.counted_units(state)["white"] != 4:
		fails += 1; print("transit counted at an end")
	if not O.move(state, 3, "loaded_embark")["ok"]:
		fails += 1; print("re-arrive failed")
	# Refusals: same locus, unknown id, unknown locus.
	if O.move(state, 3, "loaded_embark")["ok"]:
		fails += 1; print("same-locus move accepted")
	if O.move(state, 999, "loaded_embark")["ok"]:
		fails += 1; print("ghost move accepted")
	if O.move(state, 3, "moon")["ok"]:
		fails += 1; print("unknown locus accepted")
	# Materialise part of pool: 3 of 10, remainder 7 pooled,
	# conserved, counted only once materialised.
	var mat: Dictionary = O.materialise(state, "bar",
		"copper", 3, 100)
	if not mat["ok"] or mat["remainder"] != 7 or \
			not mat["conserved"]:
		fails += 1; print("materialise ", mat)
	if O.counted_units(state)["white"] != 12:
		fails += 1; print("materialised not counted ",
			O.counted_units(state))
	# Overshoot refused, mints nothing.
	if O.materialise(state, "bar", "copper", 8, 200)["ok"]:
		fails += 1; print("overshoot minted")
	if O.audit(state)["units"] != 43:
		fails += 1; print("units drifted ", O.audit(state))
	# Pool an individual back: identity lost, units conserved,
	# no longer counted.
	var p1: Dictionary = O.pool(state, 100)
	if not p1["ok"] or not p1["conserved"] or \
			not p1["identity_lost"]:
		fails += 1; print("pool ", p1)
	if O.counted_units(state)["white"] != 11:
		fails += 1; print("pooled still counted")
	if O.audit(state)["units"] != 43 or \
			O.audit(state)["duplicated"]:
		fails += 1; print("final audit ", O.audit(state))
	# Observation changes nothing: audit/count are pure reads.
	var snap := str(state)
	O.audit(state); O.counted_units(state); O.census()
	if str(state) != snap:
		fails += 1; print("observation mutated state")
	# Register row entered exactly once.
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-34.13-scale") != 1:
		fails += 1; print("register row count ",
			reg.count("ID: VERIFY-34.13-scale"))
	print("verify_prompt_19_32_gate ",
		"PASS" if fails == 0 else "FAIL",
		" PARTIAL fails=", fails,
		" open=VERIFY-34.13-scale")
	quit(1 if fails > 0 else 0)
