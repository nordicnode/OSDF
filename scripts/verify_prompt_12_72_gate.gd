extends SceneTree
## Prompt 12.72 gate. PASS PARTIAL naming
## VERIFY-51.18-12-72-topology, 70.46.
const Owner = preload("res://scripts/combat_topology.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["token_count_339",
			"ambush_family_token",
			"megabeast_arrival_token",
			"citizen_death_token",
			"exhaustion_token", "pain_ko_token",
			"martial_trance_token",
			"night_attack_tokens",
			"undead_attack_token",
			"combat_attack_bind",
			"combat_dodge_bind",
			"combat_chargedef_bind",
			"charge_attack_bind",
			"building_bridge_bind",
			"building_cage_bind",
			"fortification_bind",
			"military_bind"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["component_evidenced",
			"adjacency_evidenced",
			"reachability_evidenced",
			"enclosure_evidenced",
			"barrier_portal_evidenced",
			"split_merge_evidenced",
			"disconnected_handling_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 35 or c["reachable"] != 34 \
			or c["impossible"] != 1 \
			or c["hazards"] != 4:
		fails.append("census 35/34/1/4")
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var r: Dictionary = Owner.row(s, f)
			if not r["ok"]:
				fails.append("row ok " + s + " " + f)
				continue
			if r["impossible"]:
				if s != "combat_reports" \
						or f != "split_merge_events":
					fails.append("impossible only report split")
				continue
			for fld in ["component_membership",
					"adjacency_edges",
					"reachability_predicate",
					"enclosure_test",
					"barrier_portal_states",
					"split_merge_events",
					"disconnected_handling",
					"computation_audit",
					"persistence"]:
				if String(r[fld]).is_empty():
					fails.append("tuple " + fld)
			if r["template"].find("70.46") < 0:
				fails.append("template cited")
	# Check legs.
	var conn: Dictionary = Owner.engage(
		{"kind": "melee",
		"same_component": true,
		"adjacent": true})
	if not conn["engaged"] \
			or conn["state"] != "connected":
		fails.append("connected melee")
	var disc: Dictionary = Owner.engage(
		{"kind": "melee",
		"same_component": false,
		"adjacent": true})
	if disc["engaged"] \
			or disc["state"] != "disconnected":
		fails.append("disconnected melee refused")
	var pit_melee: Dictionary = Owner.engage(
		{"kind": "melee",
		"same_component": true,
		"adjacent": false})
	var pit_ranged: Dictionary = Owner.engage(
		{"kind": "ranged",
		"same_component": false,
		"line_of_reach": true})
	if pit_melee["engaged"] \
			or not pit_ranged["engaged"]:
		fails.append("ranged not symmetric melee")
	var sealed: Dictionary = Owner.engage(
		{"kind": "ranged",
		"line_of_reach": true,
		"enclosed_no_portal": true})
	if sealed["engaged"] \
			or sealed["state"] \
			!= "enclosed_no_portal":
		fails.append("sealed enclosure blocks")
	var closed: Dictionary = Owner.engage(
		{"kind": "charge",
		"same_component": true,
		"barrier": "closed"})
	if closed["engaged"] \
			or closed["state"] != "barrier_closed":
		fails.append("barrier closed blocks charge")
	var open_: Dictionary = Owner.engage(
		{"kind": "charge",
		"same_component": true,
		"barrier": "open"})
	if not open_["engaged"]:
		fails.append("portal open charge proceeds")
	var wrestle_cage: Dictionary = Owner.engage(
		{"kind": "wrestling",
		"same_component": true,
		"adjacent": true,
		"enclosed_no_portal": true})
	if wrestle_cage["engaged"]:
		fails.append("cage ends wrestling")
	var single: Dictionary = Owner.engage(
		{"kind": "melee",
		"same_component": false,
		"isolated_singleton": true})
	if single["state"] != "isolated_singleton" \
			or single["engaged"]:
		fails.append("isolated singleton distinct")
	var unknown: Dictionary = Owner.engage(
		{"kind": "melee",
		"same_component": true,
		"adjacent": true,
		"unknown_position": true})
	if unknown["engaged"] \
			or unknown["state"] != "unknown":
		fails.append("unknown never reachable")
	if Owner.engage({"kind": "bogus"})["ok"]:
		fails.append("unknown kind refused")
	for ev in ["door_closes", "bridge_raises",
			"collapse", "cage_seals"]:
		var sp: Dictionary = \
			Owner.barrier_change(ev, true)
		if sp["event_kind"] != "split" \
				or sp["engaged_after"] \
				or not sp["invalidated"]:
			fails.append("split " + ev)
	for ev in ["door_opens", "bridge_lowers",
			"breach"]:
		var mg: Dictionary = \
			Owner.barrier_change(ev, false)
		if mg["event_kind"] != "merge" \
				or not mg["reevaluate"]:
			fails.append("merge " + ev)
	if Owner.barrier_change("bogus", true)["ok"]:
		fails.append("unknown barrier event refused")
	for b in ["save", "load", "retire",
			"transform", "transfer",
			"mode_transfer"]:
		for st in ["connected", "disconnected",
				"enclosed_no_portal",
				"barrier_closed",
				"portal_open",
				"isolated_singleton",
				"unknown"]:
			var p: Dictionary = \
				Owner.persist_boundary(b, st)
			if not p["preserved"] \
					or p["represented_as"] != st \
					or p["unknown_reachable"]:
				fails.append("persist " + b + " " + st)
	if Owner.persist_boundary("bogus",
			"connected")["ok"]:
		fails.append("unknown boundary refused")
	if Owner.persist_boundary("save",
			"bogus")["ok"]:
		fails.append("unknown state refused")
	for h in [
			"struck_through_sealed_enclosure",
			"charge_crosses_closed_barrier",
			"ranged_reach_symmetric_with_melee",
			"engagement_persists_after_split"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "adjacency_edges")["ok"]:
		fails.append("unknown surface")
	if Owner.row("melee_combat", "bogus")["ok"]:
		fails.append("unknown form")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_72_gate PASS PARTIAL census 35 VERIFY-51.18-12-72-topology")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
