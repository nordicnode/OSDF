extends SceneTree
## Prompt 19.31 gate PARTIAL naming VERIFY-34.12-scale.
## Heterogeneous marked stocks: expand, collapse, mutate,
## refresh; counts derive/reconcile, exemplars stable, display
## never pools simulation state.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_pooling_exemplar.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.census().size() != 455:
		fails += 1; print("census ", O.census().size())
	# Heterogeneous Bars: quality/wear/owner/contaminant/
	# forbidden/named differences collapse grouped, split single.
	var items := [
		{"id": 30, "kind": "bar", "material": "bronze",
			"quality": 3, "stack_count": 4},
		{"id": 10, "kind": "bar", "material": "copper",
			"quality": 0, "wear": 2, "stack_count": 7},
		{"id": 20, "kind": "bar", "material": "tin",
			"forbidden": true, "stack_count": 5},
		{"id": 40, "kind": "bar", "material": "bronze",
			"named": true, "item_name": "Dawnbite",
			"contaminant": "blood", "owner": "Urist",
			"stack_count": 1},
		{"id": 50, "kind": "sword", "material": "iron",
			"stack_count": 2},
	]
	var before: Array = items.duplicate(true)
	# Derived count reconciles: white 11, red 6 (forbidden 5 +
	# named 1 per 19.7 inclusion).
	var rec: Dictionary = O.reconcile(items, "Bars")
	if not rec["ok"] or rec["white"] != 11 or rec["red"] != 6 \
			or rec["total"] != 17 or rec["member_units"] != 17 \
			or not rec["conserved"] or rec["members"] != 4:
		fails += 1; print("reconcile ", rec)
	if O.reconcile(items, "Nope")["ok"]:
		fails += 1; print("unknown category accepted")
	# Exemplars: all members, stable-ID order, identical on
	# re-open and after collapse/re-expand; observation and
	# display aggregation mutate/pool nothing.
	var ex1: Array = O.expand(items, "Bars")
	var ids1: Array = []
	for r in ex1:
		ids1.append(int(r["id"]))
	if ids1 != [10, 20, 30, 40]:
		fails += 1; print("exemplar order ", ids1)
	var col: Dictionary = O.collapse(ex1)
	if col["units"] != 17 or col["simulation_mutated"]:
		fails += 1; print("collapse ", col)
	var ex2: Array = O.expand(items, "Bars")
	if ex2 != ex1:
		fails += 1; print("exemplars unstable between opens")
	if items != before:
		fails += 1; print("display pooled/mutated simulation")
	# Mutation while expanded: forbid id 30 -> white 7 red 10,
	# only that individual changes; absent ID refused.
	var mut: Dictionary = O.mutate_expanded(items, 30,
		"forbidden", true)
	if not mut["ok"]:
		fails += 1; print("mutate ", mut)
	else:
		var rec2: Dictionary = O.reconcile(mut["items"], "Bars")
		if rec2["white"] != 7 or rec2["red"] != 10 \
				or not rec2["conserved"]:
			fails += 1; print("post-mutation reconcile ", rec2)
		var ex3: Array = O.expand(mut["items"], "Bars")
		for r in ex3:
			if int(r["id"]) == 30 and not r["forbidden"]:
				fails += 1; print("mutation not on exemplar")
			if int(r["id"]) == 10 and r["forbidden"]:
				fails += 1; print("mutation leaked to neighbour")
	if items != before:
		fails += 1; print("mutation mutated caller input")
	var absent: Dictionary = O.mutate_expanded(items, 999,
		"forbidden", true)
	if absent["ok"] or absent["items"] != items:
		fails += 1; print("absent id not refused ", absent)
	if O.mutate_expanded(items, 10, "quality", true)["ok"]:
		fails += 1; print("unknown field accepted")
	# Count refresh after real stock change derives anew; no
	# stale counter: remove tin stack -> red 1 (named) total 12.
	var fewer := [items[0], items[1], items[3], items[4]]
	var rec3: Dictionary = O.reconcile(fewer, "Bars")
	if rec3["white"] != 11 or rec3["red"] != 1 \
			or rec3["total"] != 12:
		fails += 1; print("refresh ", rec3)
	# Empty category: count None-form zero, expansion empty,
	# conservation trivially holds, nothing invented.
	var empty: Dictionary = O.reconcile(items, "Anvils")
	if empty["total"] != 0 or not empty["conserved"] \
			or not O.expand(items, "Anvils").is_empty():
		fails += 1; print("empty category ", empty)
	# Census rows: full tuple, display-lost named, hazards ruled.
	for r in O.census():
		if str(r["template"]).find("70.26") < 0 \
				or str(r["loss_ledger"]).find("quality") < 0 \
				or str(r["conservation_equation"]) == "":
			fails += 1; print("tuple ", r)
			break
	if O.hazard_rows().size() != 3:
		fails += 1; print("hazards ", O.hazard_rows())
	for h in O.hazard_rows():
		if str(h["ruling"]) != "repaired":
			fails += 1; print("hazard ruling ", h)
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-34.12-scale") != 1:
		fails += 1; print("register count")
	print("verify_prompt_19_31_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
