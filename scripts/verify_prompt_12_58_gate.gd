extends SceneTree
## Prompt 12.58 gate. PASS PARTIAL naming
## VERIFY-37.19-identity.
const Owner = preload("res://scripts/dead_figure_identity.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["ghost_attack_token",
			"building_toppled_by_ghost_token",
			"undead_attack_token",
			"slab_binds", "coffin_binds",
			"engrave_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["resurrection_evidenced",
			"reincarnation_evidenced",
			"returned_living_evidenced",
			"raised_undead_identity_evidenced",
			"possession_inheritance_evidenced",
			"memorial_function_evidenced",
			"identity_heir_rule_evidenced",
			"stale_reference_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 36 or c["hazards"] != 3:
		fails.append("census 36/3")
	if c["impossible"] != 11:
		fails.append("impossible 11")
	var heirs := {}
	var bearers := {}
	for successor in Owner.SUCCESSORS:
		for reference in Owner.REFERENCES:
			var r: Dictionary = Owner.row(
				successor, reference)
			if not r["ok"]:
				fails.append("row ok " + successor
					+ " " + reference)
				continue
			for f in ["entity_class",
					"identity_key_form",
					"transition",
					"heir_successor_rule",
					"reference_class", "fate",
					"id_reuse_epoch_rule",
					"stale_reference_presentation",
					"repeat_event_rule",
					"laid_to_rest_fate"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			heirs[r["heir_successor_rule"]] = true
			if r["template"].find("70.29") < 0:
				fails.append("template cited")
			if r["repeat_event_rule"].find(
					"second ghost refused") < 0:
				fails.append("second ghost refused")
			if r["laid_to_rest_fate"].find(
					"never stranded") < 0 and \
					r["laid_to_rest_fate"].find(
					"no burial or slab reference stranded") < 0:
				fails.append("laid to rest fate")
			if r["id_reuse_epoch_rule"].find(
					"ID never reused") < 0:
				fails.append("id never reused")
			if r["impossible"] and \
					r["heir_successor_rule"].find(
					"absent") < 0:
				fails.append("absent printed " + r["key"])
			var res: Dictionary = Owner.resolve(
				successor, reference)
			if res["is_bearer"]:
				bearers[reference] = \
					int(bearers.get(reference, 0)) + 1
			if res["double_counted"] \
					or res["second_ghost_duplicates"] \
					or res["second_raising_duplicates"] \
					or res["laid_to_rest_strands"] \
					or res["id_reused"] \
					or res["namesake_inherits"] \
					or not res["exclusive_single_bearer"]:
				fails.append("hazard fired " + r["key"])
	if heirs.size() != 6:
		fails.append("no inherited heir rule")
	# Exactly one bearer per live reference;
	# tombstone/absent references have none.
	for reference in ["burial_job",
			"slab_engraving",
			"haunting_grievance"]:
		if int(bearers.get(reference, 0)) != 1:
			fails.append("one bearer " + reference)
	for reference in ["kill_credit",
			"relationship", "inheritance"]:
		if int(bearers.get(reference, 0)) != 0:
			fails.append("no bearer " + reference)
	# Check legs: whole afterlife sequence,
	# bearer per reference at every stage,
	# negative controls second part, second
	# slab, namesake.
	var seq: Array = Owner.sequence()
	if seq.size() != 6:
		fails.append("sequence stages")
	if seq[0]["burial_job"] != "corpse":
		fails.append("killed burial corpse")
	if seq[1]["haunting_grievance"] != "ghost":
		fails.append("ghost grievance")
	if seq[2]["kill_credit"] != "tombstone":
		fails.append("raised credit tombstone")
	if seq[3]["slab_engraving"] != "memorial_slab":
		fails.append("slab engraving bearer")
	if seq[4]["haunting_grievance"] != "tombstone":
		fails.append("laid to rest tombstones")
	if seq[4]["burial_job"] != "corpse":
		fails.append("laid to rest burial kept")
	if not seq[5]["impossible"]:
		fails.append("returned living absent")
	var part: Dictionary = Owner.resolve(
		"severed_parts", "burial_job")
	if part["is_bearer"]:
		fails.append("second part negative control")
	var slab2: Dictionary = Owner.row(
		"memorial_slab", "slab_engraving")
	if slab2["heir_successor_rule"].find(
			"first-slab precedence") < 0:
		fails.append("second slab precedence")
	var returned: Dictionary = Owner.row(
		"returned_living", "relationship")
	if not returned["impossible"]:
		fails.append("returned living impossible")
	var inherit: Dictionary = Owner.row(
		"corpse", "inheritance")
	if not inherit["impossible"]:
		fails.append("inheritance absent")
	for h in ["two_successors_one_exclusive_reference",
			"second_ghost_duplicates_grievance",
			"laid_to_rest_strands_references"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "burial_job")["ok"]:
		fails.append("unknown successor")
	if Owner.row("corpse", "bogus")["ok"]:
		fails.append("unknown reference")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_58_gate PASS PARTIAL census 36 VERIFY-37.19-identity")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
