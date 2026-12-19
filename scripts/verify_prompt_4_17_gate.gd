extends SceneTree
## Prompt 4.17 gate PASS PARTIAL: channel x class x
## view census over time, full 70.34 tuple fields,
## masked verdicts, hidden-invariance of every channel
## varying hidden count, consistency across surfaces,
## impossible rows printed, hazards ruled interim.
const Owner := preload("res://scripts/temporal_side_channels.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 144, "census 6x6x4=144")
	var impossible := 0
	for r in rows:
		for k in ["subject_fact_host", "knower_set",
				"per_knower_state", "learning_channel",
				"display_action_ceiling",
				"leakage_verdict", "masking_verdict",
				"inference_permitted",
				"consistency_rule",
				"propagation_rumour",
				"persistence_decay",
				"correction_channel",
				"save_load_transfer",
				"feedback_surface", "impossible",
				"verify", "label"]:
			check(r.has(k) and (str(r[k]) != ""
				or k == "impossible"), "tuple " + k)
		check(r["verify"] == Owner.VERIFY_ROW, "verify")
		check(r["masking_verdict"]
			== "masked with the glyph", "masked")
		check("no position inference"
			in r["inference_permitted"], "no inference")
		if r["impossible"] != "":
			impossible += 1
	check(impossible == 24, "impossible rows printed 24")
	check(Owner.row("bogus", "undiscovered_ambusher",
		"map").is_empty(), "unknown channel refused")
	check(Owner.row("blink", "bogus", "map").is_empty(),
		"unknown class refused")
	check(Owner.row("blink", "undiscovered_ambusher",
		"bogus").is_empty(), "unknown view refused")
	# Hidden invariance over time: absent vs 1 vs many
	# hidden, every tick in two full blink periods.
	for tick in range(0, 200):
		for hidden in [0, 1, 7, 500]:
			check(Owner.blink_on(tick, hidden)
				== Owner.blink_on(tick, 0),
				"blink hidden-invariant")
			check(Owner.phase_offset(tick, hidden)
				== Owner.phase_offset(tick, 0),
				"phase hidden-invariant")
			check(Owner.colour_cycle_step(tick, hidden)
				== Owner.colour_cycle_step(tick, 0),
				"cycle hidden-invariant")
			check(Owner.minimap_pulse_on(tick, hidden)
				== Owner.minimap_pulse_on(tick, 0),
				"pulse hidden-invariant")
			check(Owner.overlay_total(17, hidden) == 17,
				"overlay total entitled only")
			check(Owner.frame_cost_class(5000, hidden)
				== Owner.frame_cost_class(5000, 0),
				"frame cost hidden-invariant")
	# Consistency: blink and minimap pulse agree, so
	# channels cannot triangulate what each withholds.
	for tick in range(0, 200):
		check(Owner.blink_on(tick, 3)
			== Owner.minimap_pulse_on(tick, 3),
			"channels consistent")
	check(Owner.hazards().size() == 4, "hazards 4")
	for h in Owner.hazards():
		check(h[1] == "repaired-interim",
			"hazard labelled interim")
	if fails == 0:
		print("verify_prompt_4_17_gate PASS PARTIAL ",
			Owner.VERIFY_ROW)
	else:
		print("verify_prompt_4_17_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
