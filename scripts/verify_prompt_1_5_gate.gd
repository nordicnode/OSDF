extends SceneTree

## Prompt 1.5 gate: entity lifecycle registry. PASS PARTIAL
## naming VERIFY-41.15-1-5-lifecycle and Prompt 70.36.

const Owner := preload("res://scripts/entity_lifecycle_registry.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", label)


func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 150, "census 6 classes x 5 states x 5 references = 150")
	var impossible := 0
	for r in rows:
		for key in ["entity_class", "state", "reference", "entry_guard",
				"exit_guard", "reversibility", "interrupted_fate", "residue",
				"save_load_mode", "visible_surface", "verify_row",
				"template_owner", "label"]:
			check(r.has(key) and str(r[key]) != "", "tuple key %s" % key)
		check(r["verify_row"] == "VERIFY-41.15-1-5-lifecycle", "verify named")
		check(r["template_owner"] == "Prompt 70.36", "template cited")
		if r["impossible"]:
			impossible += 1
	# creating 5 + destroyed 3 + swept 4 = 12 per class x 6
	check(impossible == 72, "72 impossible combinations")

	var reg = Owner.new()
	# Interrupted creation: invisible, rollback, retry no duplicate.
	check(reg.begin_create("unit", 1).has("ok"), "begin create")
	for ref in Owner.REFERENCES:
		check(not reg.resolve(1, ref)["resolves"], "creating invisible to " + ref)
	check(reg.count_live("unit") == 0, "creating not counted")
	check(reg.attach_claim(1, 9).has("error"), "claim on creating refused")
	check(reg.interrupt_create(1).has("ok"), "interrupt rolls back")
	check(not reg.resolve(1, "history")["resolves"], "rollback leaves no residue")
	check(reg.begin_create("unit", 1).has("ok"), "retry same id lawful")
	check(reg.begin_create("unit", 1).has("error"), "duplicate begin refused")
	check(reg.complete_create(1).has("ok"), "complete to live")
	check(reg.resolve(1, "claim")["target"] == "entity", "live resolves to entity")
	check(reg.count_live("unit") == 1, "live counted")

	# Marking: no new claims, reversible; destroy absorbing.
	check(reg.attach_claim(1, 9).has("ok"), "claim on live")
	check(reg.destroy(1).has("error"), "live destroy refused")
	check(reg.mark(1).has("ok"), "mark")
	check(reg.attach_claim(1, 10).has("error"), "new claim on marked refused")
	check(reg.count_live("unit") == 1, "marked still counted")
	check(reg.unmark(1).has("ok"), "unmark reversible")
	check(reg.mark(1).has("ok"), "re-mark")
	var d: Dictionary = reg.destroy(1)
	check(d.has("ok") and d["released_claims"] == [9], "destroy releases claims once")
	check(reg.unmark(1).has("error"), "destroyed absorbing, unmark refused")
	check(reg.attach_claim(1, 11).has("error"), "claim on destroyed refused")
	check(reg.resolve(1, "history")["target"] == "tombstone",
		"destroyed history resolves to tombstone")
	check(not reg.resolve(1, "claim")["resolves"], "destroyed claim reference dead")
	check(reg.count_live("unit") == 0 and reg.count_residue("unit") == 1,
		"destroyed leaves count residue only")

	# Sweep distinct, retention-gated, tombstone survives.
	check(reg.sweep(1).has("error"), "sweep before retention end refused")
	check(reg.end_retention(1).has("ok"), "retention ends")
	check(reg.sweep(1).has("ok"), "sweep")
	check(reg.count_residue("unit") == 0, "sweep removes count residue")
	check(reg.resolve(1, "history")["target"] == "tombstone",
		"swept history tombstone remains")
	check(not reg.resolve(1, "count")["resolves"], "swept count reference dead")
	check(reg.begin_create("unit", 1).has("error"), "swept id never reused")
	check(reg.sweep(1).has("error"), "double sweep refused")

	# Save/load preserves states distinctly; forged refused.
	var reg2 = Owner.new()
	reg2.begin_create("item", 2)
	reg2.begin_create("item", 3)
	reg2.complete_create(3)
	reg2.mark(3)
	var snap: Dictionary = reg2.snapshot()
	var reg3 = Owner.new()
	check(reg3.restore(snap).has("ok"), "restore lawful")
	check(not reg3.resolve(2, "count")["resolves"],
		"reload does not complete interrupted creation")
	check(reg3.attach_claim(3, 1).has("error"), "reload does not unmark")
	check(reg3.unmark(3).has("ok"), "marked state preserved, unmark still lawful")
	var forged := snap.duplicate(true)
	forged["entities"][3]["state"] = "swept"
	check(Owner.new().restore(forged).has("error"),
		"forged swept without tombstone refused")
	forged = snap.duplicate(true)
	forged["entities"][3]["state"] = "banana"
	check(Owner.new().restore(forged).has("error"), "forged state refused")

	if fails == 0:
		print("PASS PARTIAL Prompt 1.5 lifecycle registry; ",
			"VERIFY-41.15-1-5-lifecycle open, template Prompt 70.36 not landed")
	else:
		print("FAIL Prompt 1.5 fails=", fails)
	quit(1 if fails > 0 else 0)
