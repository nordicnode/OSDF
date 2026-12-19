extends SceneTree

## Prompt 1.12 gate: core provenance record. PARTIAL
## naming VERIFY-48.15-1-12-provenance, template 70.43.

const Owner := preload("res://scripts/core_provenance_record.gd")

var fails := 0


func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)


func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 216, "census 6x6x6=216 got %d" % rows.size())
	var impossible := 0
	var seen := {}
	for r in rows:
		var key := "%s/%s/%s" % [r["surface"],
			r["provenance_form"], r["variant"]]
		check(not seen.has(key), "duplicate row " + key)
		seen[key] = true
		if r["impossible"]:
			impossible += 1
		for f in ["impossible_proof", "thing_class",
				"provenance_class", "origin_event",
				"originator_source", "derivation_chain",
				"copy_status", "inherited_vs_acquired",
				"loss_forgery", "lineage_persistence",
				"unknown_representation", "distinction",
				"verify_row", "template_owner", "label"]:
			check(String(r[f]) != "", "blank %s %s" % [key, f])
	check(impossible == 12, "impossible printed %d" % impossible)

	# Undisturbed original negative control, every surface.
	for surface in Owner.SURFACES:
		var reg = Owner.new()
		var out = reg.register_original("t", surface,
			"created", "maker", {"trait": 1}, "parent")
		check(out["ok"], "original on " + surface)
		var d = reg.display("t")
		check(d["copy_status"] == "original"
			and d["copy_generation"] == 0
			and d["originator"] == "maker"
			and d["chain"].size() == 1, "display " + surface)

	# Origin/originator mandatory; inherited needs source;
	# unrowed surface and duplicate refused.
	var reg = Owner.new()
	check(not reg.register_original("a", "items", "", "maker")["ok"],
		"no origin refused")
	check(not reg.register_original("a", "items", "made", "")["ok"],
		"no originator refused")
	check(not reg.register_original("a", "items", "made", "maker",
		{"x": 1})["ok"], "inherited without source refused")
	check(not reg.register_original("a", "bogus", "made", "maker")["ok"],
		"unrowed surface refused")
	check(reg.register_original("sword", "items", "forged at anvil",
		"smith", {"material": "steel"}, "ingot")["ok"], "sword")
	check(not reg.register_original("sword", "items", "made",
		"other")["ok"], "duplicate refused")

	# Copy: generation increments, source named, never
	# presented as original; copy of copy is generation 2.
	check(reg.copy_thing("sword_copy", "sword", "scribe")["ok"], "copy")
	var cd = reg.display("sword_copy")
	check(cd["copy_status"] == "copied"
		and cd["copy_generation"] == 1
		and cd["originator"] == "smith"
		and cd["chain"].size() == 2, "copy display")
	check(reg.copy_thing("sword_copy2", "sword_copy", "scribe")["ok"],
		"copy of copy")
	check(reg.display("sword_copy2")["copy_generation"] == 2,
		"generation 2")

	# Derivation extends chain, earlier steps verbatim.
	check(reg.derive("dagger", "sword", "reforged smaller",
		"smith", {"material": "steel"})["ok"], "derive")
	var dd = reg.display("dagger")
	check(dd["copy_status"] == "derived"
		and dd["chain"].size() == 2
		and dd["chain"][0]["event"] == "forged at anvil"
		and dd["inheritance_source"] == "sword", "derived display")
	check(not reg.derive("x", "sword", "", "smith")["ok"],
		"unnamed derivation step refused")

	# Inherited vs acquired kept apart; reclassification
	# refused.
	check(reg.acquire("sword", "notch", true, "battle")["ok"], "acquire")
	check(not reg.acquire("sword", "material", "iron", "battle")["ok"],
		"inherited reclassified as acquired refused")
	var sd = reg.display("sword")
	check(sd["inherited"] == {"material": "steel"}
		and sd["acquired"].has("notch")
		and not sd["acquired"].has("material"), "split display")

	# Forgery detected, genuine descent unchanged.
	check(reg.claim_originator("sword", "smith")["genuine"],
		"genuine claim")
	var forged = reg.claim_originator("sword", "impostor")
	check(forged["ok"] and not forged["genuine"]
		and forged["forged"], "forgery detected")
	check(reg.display("sword")["originator"] == "smith"
		and reg.display("sword")["forgeries"].size() == 1,
		"descent unchanged by forgery")

	# Transform and transfer extend ancestry, never a
	# fresh original; copy status survives both.
	check(reg.transform("sword_copy", "melted to ingot", "smith")["ok"],
		"transform")
	check(reg.transfer("sword_copy", "vault", "hauler")["ok"],
		"transfer")
	var td = reg.display("sword_copy")
	check(td["copy_status"] == "copied"
		and td["chain"].size() == 4
		and td["holder"] == "vault", "ancestry kept")

	# Unknown distinct from lost; neither backfilled,
	# derived from, copied into known, or continued.
	check(reg.register_unknown("mystery", "entities")["ok"], "unknown")
	check(reg.display("mystery")["status"] == "unknown"
		and reg.display("mystery")["loss_point"] == "",
		"unknown display")
	check(not reg.claim_originator("mystery", "someone")["ok"],
		"unknown backfill refused")
	check(not reg.copy_thing("mystery_copy", "mystery", "scribe")["ok"],
		"copy of unknown refused")
	check(reg.register_original("relic", "items", "founded",
		"founder")["ok"], "relic")
	check(reg.lose_provenance("relic", "archive fire")["ok"], "lose")
	var ld = reg.display("relic")
	check(ld["status"] == "lost"
		and ld["loss_point"] == "archive fire"
		and ld["originator"] == "" and ld["chain"].is_empty(),
		"lost display distinct from unknown")
	check(not reg.claim_originator("relic", "founder")["ok"],
		"lost backfill refused")
	check(not reg.transform("relic", "reshaped", "smith")["ok"],
		"lost lineage not silently continued")
	check(not reg.lose_provenance("mystery", "fire")["ok"],
		"unknown cannot be lost")

	# Unrowed provenance shows no invented attribution.
	check(not reg.display("nonexistent")["ok"], "unrowed display")

	# Save/load roundtrip preserves every form verbatim.
	var saved = reg.serialize()
	var reg2 = Owner.new()
	check(reg2.deserialize(saved)["ok"], "roundtrip load")
	check(reg2.display("sword_copy2")["copy_generation"] == 2
		and reg2.display("sword")["forgeries"].size() == 1
		and reg2.display("relic")["status"] == "lost"
		and reg2.display("mystery")["status"] == "unknown"
		and reg2.display("dagger")["chain"].size() == 2,
		"roundtrip preserved")

	# Forged saves refused: copy as original, truncated
	# chain, backfilled unknown.
	var bad1 = reg.serialize()
	bad1["sword_copy"]["copy_status"] = "original"
	check(not Owner.new().deserialize(bad1)["ok"],
		"copy as original in save refused")
	var bad2 = reg.serialize()
	bad2["dagger"]["chain"] = [bad2["dagger"]["chain"][0]]
	check(not Owner.new().deserialize(bad2)["ok"],
		"truncated chain in save refused")
	var bad3 = reg.serialize()
	bad3["mystery"]["originator"] = "invented"
	check(not Owner.new().deserialize(bad3)["ok"],
		"backfilled unknown in save refused")

	if fails == 0:
		print("PASS PARTIAL verify_prompt_1_12_gate census=216 impossible=12")
	else:
		print("FAIL verify_prompt_1_12_gate fails=", fails)
	quit(1 if fails > 0 else 0)
