extends SceneTree
## Prompt 17.25 gate PARTIAL: citizen provenance forms.
## 4 surfaces x 6 provenance forms = 24 rows (22
## possible, 2 impossible printed), 7 variants, 5
## boundaries, parentage and kin labels, migration
## origin with copied/forged/unverifiable identity,
## inherited-versus-acquired traits, provenance loss
## distinct from unknown, and lineage persistence
## across death, transform and save/load. Interim
## behind the 1 open verification row; PARTIAL.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/citizen_provenance.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate %s" % str(M.validate()))
	var c: Dictionary = M.census()
	if int(c["surfaces"]) != 4 or int(c["provenance_forms"]) != 6 \
			or int(c["variants"]) != 7 \
			or int(c["boundaries"]) != 5 \
			or int(c["rows"]) != 24 \
			or int(c["possible_rows"]) != 22 \
			or int(c["impossible_rows"]) != 2 \
			or int(c["hazards"]) != 6 or int(c["vrf_rows"]) != 1 \
			or int(c["fixture_legs"]) != 6 \
			or int(c["identity_states"]) != 4:
		fails += 1; lines.append("census %s" % str(c))
	for surface in M.SURFACES:
		for form in M.PROVENANCE_FORMS:
			var r: Dictionary = M.row(surface, form)
			if r.is_empty() or not bool(r["interim"]) \
					or r["verify"] != ["VERIFY-48.23-17-25-provenance"] \
					or str(r["template_cited"]) != "70.43" \
					or str(r["host_cited"]) != "17.24":
				fails += 1; lines.append("row " + surface)
	if bool(M.row("death_cleanup", "copied_versus_original")["possible"]) \
			or bool(M.row("squad_burrow_membership",
				"inherited_versus_acquired")["possible"]) \
			or not M.row("nope", "origin_derivation_chain").is_empty():
		fails += 1; lines.append("impossible rows")
	# Birth, parentage, generation and kin labels.
	var o = M.new()
	o.record_arrival("mother", "Mountainhome", "wave1", "original", ["gm1", "gf1"])
	o.record_arrival("father", "Mountainhome", "wave1", "original", ["gm2", "gf2"])
	o.record_arrival("stepfather", "Mountainhome", "wave2")
	var born: Dictionary = o.record_birth(
		"child1", ["mother", "father"], "Fortress", 1)
	if str(born["standing"]) != "born_original" \
			or int(born["generation"]) != 1 \
			or not bool(born["parentage_known"]):
		fails += 1; lines.append("birth %s" % str(born))
	o.record_birth("child2", ["mother", "father"], "Fortress", 2)
	o.record_birth("halfchild", ["mother", "stepfather"], "Fortress", 3)
	o.record_birth("grandchild", ["child1", "outsider"], "Fortress", 1)
	if o.kin_label("child1", "mother") != "parent" \
			or o.kin_label("mother", "child1") != "child" \
			or o.kin_label("child1", "child2") != "sibling" \
			or o.kin_label("child1", "halfchild") != "half_sibling" \
			or o.kin_label("grandchild", "mother") != "grandparent" \
			or o.kin_label("mother", "father") != "unrelated_recorded":
		fails += 1; lines.append("kin labels")
	# Unknown parentage explicit, never invented.
	var orphan: Dictionary = o.record_birth("orphan", [], "Fortress", 1)
	if str(orphan["parentage"]) != "unknown" \
			or o.kin_label("orphan", "mother") != "unknown" \
			or o.provenance_state("orphan", "parentage") != "unknown":
		fails += 1; lines.append("unknown parentage %s" % str(orphan))
	var unverifiable_claim: Dictionary = o.claim_parentage(
		"orphan", "mother")
	if str(unverifiable_claim["standing"]) \
			!= "unverifiable_unknown_parentage" \
			or bool(unverifiable_claim["accepted_as_genuine"]):
		fails += 1; lines.append("unknown claim promoted")
	# Forged attribution detected, genuine descent distinct.
	var forged: Dictionary = o.claim_parentage("child1", "stepfather")
	if str(forged["standing"]) != "forged_attribution_detected" \
			or bool(forged["accepted_as_genuine"]) \
			or (forged["recorded_parents"] as Array).size() != 2:
		fails += 1; lines.append("forged claim %s" % str(forged))
	if str(o.claim_parentage("child1", "mother")["standing"]) \
			!= "genuine_descent_confirmed":
		fails += 1; lines.append("genuine claim refused")
	# Migration origin: original, copied, forged, unverifiable.
	var m = M.new()
	var original: Dictionary = m.record_arrival(
		"miner", "Mountainhome", "wave1", "original",
		["pm", "pf"], {"mining": "Legendary", "masonry": "Great"})
	if not bool(original["accepted_as_genuine"]) \
			or int(original["skills_recorded"]) != 2 \
			or str(m.citizens["miner"]["skills"]["mining"]["provenance"]) \
				!= "acquired_before_arrival":
		fails += 1; lines.append("arrival original %s" % str(original))
	var copied_arrival: Dictionary = m.record_arrival(
		"copycat", "Mountainhome", "wave1", "copied",
		["pm", "pf"], {}, 2)
	if bool(copied_arrival["accepted_as_genuine"]) \
			or int(copied_arrival["copy_generation"]) != 2:
		fails += 1; lines.append("arrival copied")
	var forged_arrival: Dictionary = m.record_arrival(
		"impostor", "Mountainhome", "wave1", "forged", ["pm"])
	if bool(forged_arrival["accepted_as_genuine"]) \
			or m.surfaced.size() != 1:
		fails += 1; lines.append("arrival forged accepted")
	var unverifiable: Dictionary = m.record_arrival(
		"stranger", "Mountainhome", "wave1", "unverifiable",
		["claimed_parent"])
	if str(unverifiable["parentage"]) != "unknown" \
			or bool(m.citizens["stranger"]["parentage_known"]):
		fails += 1; lines.append("arrival unverifiable invented")
	if str(m.record_arrival("badcopy", "X", "w", "copied")["standing"]) \
			!= "refused_copy_without_generation":
		fails += 1; lines.append("copy without generation accepted")
	# Copy identity: generation past source, original untouched.
	var copy: Dictionary = m.copy_identity("miner", "miner_copy")
	if int(copy["copy_generation"]) != 1 \
			or not bool(copy["original_untouched"]) \
			or bool(copy["accepted_as_genuine"]) \
			or str(m.citizens["miner"]["identity_state"]) != "original":
		fails += 1; lines.append("copy identity %s" % str(copy))
	var copy2: Dictionary = m.copy_identity("miner_copy", "miner_copy2")
	if int(copy2["copy_generation"]) != 2:
		fails += 1; lines.append("copy generation chain")
	# Inherited versus acquired, per-trait source, conflation refused.
	var t = M.new()
	t.record_birth("kid", ["mother", "father"], "Fortress", 1)
	var inherited: Dictionary = t.record_trait(
		"kid", "trait", "greed", "inherited", "mother", 72, 1)
	if str(inherited["standing"]) != "recorded" \
			or str(inherited["source"]) != "mother":
		fails += 1; lines.append("inherited trait")
	var conflated: Dictionary = t.record_trait(
		"kid", "trait", "greed", "acquired", "fortress_trade", 40)
	if str(conflated["standing"]) != "refused_conflation" \
			or str(conflated["kept"]) != "inherited":
		fails += 1; lines.append("trait conflation merged")
	var acquired: Dictionary = t.record_trait(
		"kid", "skill", "mining", "acquired", "fortress_mining", 5)
	if str(acquired["standing"]) != "recorded":
		fails += 1; lines.append("acquired skill")
	var belief: Dictionary = t.record_trait(
		"kid", "belief", "family", "inherited", "cultural_values", 35, 1)
	if str(belief["standing"]) != "recorded":
		fails += 1; lines.append("inherited belief")
	if str(t.record_trait("kid", "trait", "x", "acquired", "y", 101)["standing"]) \
			!= "refused_facet_out_of_range" \
			or str(t.record_trait("kid", "belief", "x", "acquired", "y", -51)["standing"]) \
				!= "refused_belief_out_of_range" \
			or str(t.record_trait("kid", "trait", "y", "inherited", "mother", 50)["standing"]) \
				!= "refused_inherited_without_generation":
		fails += 1; lines.append("trait ranges/generation")
	if str(t.record_trait("kid", "trait", "greed", "inherited", "mother", 72, 1)["standing"]) \
			!= "already_recorded_no_duplicate":
		fails += 1; lines.append("trait duplicate")
	# Membership from assigning order only, not family.
	var g = M.new()
	g.record_birth("member", ["mother", "father"], "Fortress", 1)
	if str(g.assign_membership("member", "s1", ["bur1"], "family")["standing"]) \
			!= "refused_family_derived_membership" \
			or str(g.citizens["member"]["squad"]) != "":
		fails += 1; lines.append("family membership granted")
	var assigned: Dictionary = g.assign_membership(
		"member", "s1", ["bur1"], "captain_order_7")
	if str(assigned["standing"]) != "assigned" \
			or str(assigned["membership_source"]) != "captain_order_7":
		fails += 1; lines.append("membership assignment")
	# Death: lineage persists to legends, loss named.
	var d = M.new()
	d.record_arrival("elder", "Mountainhome", "wave1", "original", ["gp"])
	d.record_birth("heir", ["elder", "spouse1"], "Fortress", 1)
	d.assign_membership("elder", "s1", ["bur1"], "captain_order_1")
	var death: Dictionary = d.record_death("elder")
	if not bool(death["lineage_persisted"]) \
			or int(death["descendants_referencing"]) != 1 \
			or (death["lost_named"] as Array).size() != 2 \
			or (death["legends_parents"] as Array).size() != 1 \
			or d.kin_label("heir", "elder") != "parent":
		fails += 1; lines.append("death lineage %s" % str(death))
	if str(d.record_death("elder")["standing"]) != "refused_death":
		fails += 1; lines.append("death duplicate")
	# Transform keeps ancestry, distinct from fresh original.
	var tr = M.new()
	tr.record_arrival("mother", "Mountainhome", "wave1")
	tr.record_arrival("father", "Mountainhome", "wave1")
	tr.record_birth("were", ["mother", "father"], "Fortress", 1)
	var transformed: Dictionary = tr.transform("were", "werebeast")
	if (transformed["parents_kept"] as Array).size() != 2 \
			or int(transformed["generation_kept"]) != 1 \
			or bool(transformed["fresh_original"]):
		fails += 1; lines.append("transform ancestry %s" % str(transformed))
	# Provenance loss distinct from unknown.
	var lost: Dictionary = tr.lose_provenance("were", "parentage")
	if str(lost["reads_back_as"]) != "lost_not_unknown" \
			or tr.provenance_state("were", "parentage") != "lost":
		fails += 1; lines.append("provenance loss %s" % str(lost))
	if str(tr.lose_provenance("were", "parentage")["standing"]) \
			!= "already_lost_no_duplicate":
		fails += 1; lines.append("loss duplicate")
	# Boundaries preserve exactly, invent nothing.
	for boundary in M.BOUNDARIES:
		var crossed: Dictionary = d.cross_boundary("heir", boundary)
		if str(crossed["standing"]) != "lineage_preserved" \
				or (crossed["parents"] as Array).size() != 2 \
				or bool(crossed["ungranted_outcomes_invented"]):
			fails += 1; lines.append("boundary " + boundary)
	if str(d.cross_boundary("heir", "nowhere")["standing"]) \
			!= "refused_boundary":
		fails += 1; lines.append("bad boundary accepted")
	# Save/load preserves lineage, loss and surfaced checks.
	var restored = M.new()
	restored.load_state(tr.save_state())
	if restored.provenance_state("were", "parentage") != "lost" \
			or str(restored.citizens["were"]["form"]) != "werebeast" \
			or restored.surfaced.size() != tr.surfaced.size():
		fails += 1; lines.append("save/load provenance")
	var legs: Array = M.fixture_legs()
	if legs.size() != 6:
		fails += 1; lines.append("fixture legs %d" % legs.size())
	for leg in legs:
		if str(leg["fixture_cited"]) != "6.14" \
				or bool(leg["listed_in_start_playing"]) \
				or bool(leg["writes_gamelog_legends_records"]) \
				or not bool(leg["outside_data_save"]) \
				or str(leg["status"]) != "PARTIAL-until-staged-genuine" \
				or (leg["negative_assertions"] as Array).size() != 6:
			fails += 1; lines.append("fixture leg " + str(leg["leg"]))
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/citizen_provenance.gd")
	if not src.contains("project-chosen, non-classic") \
			or not src.contains("half-brother or half-sister") \
			or not src.contains("as high as Legendary"):
		fails += 1; lines.append("interim/evidence unlabelled")
	# Neighbour preserved: Prompt 17.24 owner still validates.
	var neighbour = load("res://scripts/citizen_failure.gd")
	if not neighbour.validate().is_empty():
		fails += 1; lines.append("neighbour 17.24 validate")
	# Register: exactly 1 open row for this prompt (never published).
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("VERIFY-48.23-17-25-provenance") != 1:
		fails += 1
		lines.append("register row count %d"
			% reg.count("VERIFY-48.23-17-25-provenance"))
	if fails == 0:
		print("Prompt 17.25 gate PASS PARTIAL fails=0 rows=24 possible=22 impossible=2 half_sibling=1 forged_detected=1 copy_generation=2 conflation_refused=1 lineage_persisted=1 loss_distinct_unknown=1")
	else:
		print("Prompt 17.25 gate FAIL PARTIAL fails=%d %s" % [fails, "; ".join(lines)])
	quit(1 if fails > 0 else 0)
