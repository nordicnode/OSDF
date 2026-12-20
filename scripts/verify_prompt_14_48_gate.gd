extends SceneTree
## Prompt 14.48 gate PASS PARTIAL VERIFY-219-01-F18-14-48-provenance
const Owner = preload("res://scripts/delayed_effect_provenance.gd")
func _init() -> void:
	var fails: Array = []
	for k in ["chain_retention_evidenced", "intervening_break_evidenced", "attribution_decay_evidenced", "credit_blame_split_evidenced", "pause_speed_survival_evidenced", "no_cause_marking_evidenced"]:
		if Owner.GENUINE[k]: fails.append("unevidenced " + k)
	for k in ["cave_collapse_announcement_evidenced", "mandate_announcements_evidenced", "crime_witness_announcements_evidenced"]:
		if not Owner.GENUINE[k]: fails.append("genuine pin " + k)
	var n := 0
	var reachable := 0
	for c in Owner.CLASSES:
		for form in Owner.FORMS:
			var row: Dictionary = Owner.row(c, form)
			n += 1
			if not row["ok"] or row["classic"]: fails.append("row " + c + " " + form)
			if row["reachable"]: reachable += 1
			for fld in ["causality_census", "causality_tuple", "chain_retention", "intervening_break", "pause_speed_survival", "attribution_decay", "hazard_labelling", "feedback_surface", "persistence", "unknown_class", "behaviour"]:
				if not row.has(fld) or String(row[fld]) == "": fails.append("tuple " + c + " " + form + " " + fld)
	if n != 32 or reachable != 32 or Owner.census()["rows"] != 32 or Owner.census()["impossible"] != 0: fails.append("census")
	if Owner.INTERVENTIONS.size() != 6 or Owner.CHAIN_CUTOFF != 4: fails.append("interventions cutoff")
	# Chain retention exact interim: cutoff four, truncation printed by cap.
	if Owner.retained_chain(0) != 0 or Owner.retained_chain(1) != 1 or Owner.retained_chain(4) != 4 or Owner.retained_chain(9) != 4: fails.append("retained chain interim")
	if Owner.retained_chain(-1) != -1: fails.append("negative chain refused")
	# Decay exact interim: original before point, successor at and after.
	if Owner.attribution("delayed_collapse", 100799) != "original_chain": fails.append("collapse before decay interim")
	if Owner.attribution("delayed_collapse", 100800) != "environmental": fails.append("collapse at decay interim")
	if Owner.attribution("poison_onset", 33599) != "original_chain" or Owner.attribution("poison_onset", 33600) != "environmental": fails.append("poison decay interim")
	if Owner.attribution("mandate_consequence", 403199) != "original_chain" or Owner.attribution("mandate_consequence", 403200) != "explicit_no_cause": fails.append("mandate decay interim")
	if Owner.attribution("crime_consequence", 403200) != "explicit_no_cause": fails.append("crime decay interim")
	if Owner.attribution("delayed_collapse", 0) != "original_chain": fails.append("zero delay original interim")
	if Owner.attribution("lottery", 10) != "refused": fails.append("unknown class refused")
	if Owner.attribution("poison_onset", -1) != "refused": fails.append("negative delay refused")
	# Intervening actions exact interim: witness breaks nothing.
	for f in ["repair", "countermand", "treatment", "hazard_removal"]:
		if Owner.intervention(f) != "breaks_chain": fails.append("breaks " + f)
	if Owner.intervention("new_order") != "shares_chain": fails.append("new order shares interim")
	if Owner.intervention("witness_presence") != "leaves_chain_intact": fails.append("witness intact interim")
	if Owner.intervention("gossip") != "refused": fails.append("unknown intervention refused")
	# Pause and speed never rewrite provenance; unknown stays unknown.
	for a in ["original_chain", "environmental", "explicit_no_cause", "unknown"]:
		if Owner.provenance_after_pause_speed(a) != a: fails.append("pause speed survival " + a)
	if Owner.provenance_after_pause_speed("the butler") != "refused": fails.append("unknown attribution refused")
	# Shared credit exact interim: equal shares summing to one.
	if Owner.shared_share(1) != 1.0 or Owner.shared_share(2) != 0.5 or Owner.shared_share(4) != 0.25: fails.append("shared share interim")
	if absf(Owner.shared_share(3) * 3.0 - 1.0) > 0.000001: fails.append("shared share sums to one interim")
	if Owner.shared_share(0) != -1.0 or Owner.shared_share(-2) != -1.0: fails.append("nonpositive recipients refused")
	if Owner.row("lottery", "chain_retention")["ok"]: fails.append("unknown class row refused")
	if Owner.row("poison_onset", "causality")["ok"]: fails.append("unknown form refused")
	for h in Owner.HAZARDS:
		if not String(Owner.HAZARDS[h]).begins_with("repaired"): fails.append("hazard ruling " + h)
	if not Owner.assess(false, false, false, false, false, false)["flags"].is_empty(): fails.append("clean provenance")
	for i in 6:
		var arr := [false, false, false, false, false, false]
		arr[i] = true
		if Owner.assess(arr[0], arr[1], arr[2], arr[3], arr[4], arr[5])["flags"].is_empty(): fails.append("hazard flagged " + str(i))
	if fails.is_empty(): print("verify_prompt_14_48_gate PASS PARTIAL census rows 32 reachable 32 VERIFY-219-01-F18-14-48-provenance"); quit(0)
	else:
		for x in fails: printerr("FAIL ", x)
		quit(1)
