extends SceneTree
## Prompt 14.36 gate PASS PARTIAL VERIFY-202-01-F18-14-36-atomicity
const Owner = preload("res://scripts/transfer_atomicity.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["inheritance_evidenced", "confiscation_evidenced", "classic_item_owner_surface_evidenced", "title_commit_phase_evidenced", "custody_changes_title_evidenced", "claim_as_title_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["trade_seize_bind_evidenced", "prohibited_goods_exclusion_bind_evidenced", "claim_unclaim_forbid_state_verbs_evidenced", "crime_witness_announcements_evidenced", "pet_owner_announcements_evidenced", "forbid_at_death_orders_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for s in Owner.SURFACES:
		for f in Owner.FORMS:
			var row: Dictionary = Owner.row(s, f)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + s + " " + f)
			if row["reachable"]: reachable += 1
			for fld in ["asset_event_census", "ownership_tuple", "rights_bundle", "transfer_moment", "dispute_state", "observable_surface", "commit_order", "hazard_labelling", "unevidenced_labelling", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + s + " " + f + " " + fld)
	if n != 72 or reachable != 60 or Owner.census()["rows"] != 72 or Owner.census()["impossible"] != 12: fails.append("census")
	if Owner.title_verdict("trade") != "title_moves_at_commit": fails.append("trade moves title interim")
	for cls in ["drop", "job_claim", "pickup", "forbidding", "theft_crime_witness"]:
		if Owner.title_verdict(cls) != "title_unchanged": fails.append("title unchanged interim " + cls)
	for cls in ["inheritance", "confiscation", "retired_transfer"]:
		if Owner.title_verdict(cls) != "": fails.append("no-evidence refused verdict " + cls)
	# Commit order deterministic across input order, unknowns refused.
	var c1: Array = Owner.commit(["rights_recomputation", "title_change", "custody_change", "claim_acquisition", "claim_release"])
	if c1 != ["claim_release", "claim_acquisition", "custody_change", "title_change", "rights_recomputation"]: fails.append("commit order interim " + str(c1))
	var c2: Array = Owner.commit(["custody_change", "claim_release", "custody_change", "private_phase"])
	if c2 != ["claim_release", "custody_change"]: fails.append("commit dedup and unknown refused interim " + str(c2))
	if Owner.commit_priority("private_phase") != -1: fails.append("unknown phase refused position")
	if Owner.custody_alone_changes_title(): fails.append("custody alone never title interim")
	if Owner.claim_is_title(): fails.append("claim never title interim")
	for v in ["forbid", "melt", "dump", "hide", "claim", "unclaim"]:
		if Owner.verb_verdict(v) != "granted_interim": fails.append("evidenced verb interim " + v)
	for v in ["use", "sell", "destroy", "release"]:
		if Owner.verb_verdict(v) != "refused_non_classic": fails.append("non-classic bundle refused " + v)
	if Owner.verb_verdict("confiscate") != "": fails.append("unknown verb refused")
	if Owner.owners_after_commit() != 1: fails.append("exactly one owner interim")
	if Owner.row("inheritance", "transfer_moment")["reachable"]: fails.append("no-evidence transfer impossible printed")
	if Owner.row("confiscation", "rights_bundle")["reachable"]: fails.append("no-evidence rights impossible printed")
	if Owner.row("trade", "asset_event_census")["behaviour"] == Owner.row("trade", "commit_order")["behaviour"]: fails.append("census distinct from commit")
	if Owner.row("retired_transfer", "asset_event_census")["ok"]: fails.append("unknown transfer refused")
	if Owner.row("trade", "private_atomicity")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean atomicity")
	for i in 6:
		var a := [false, false, false, false, false, false]
		a[i] = true
		if Owner.assess(a[0], a[1], a[2], a[3], a[4], a[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_36_gate PASS PARTIAL census rows 72 reachable 60 VERIFY-202-01-F18-14-36-atomicity"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
