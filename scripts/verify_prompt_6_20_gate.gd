extends SceneTree
## Prompt 6.20 gate PASS PARTIAL: census
## 6 classes x 3 states full 70.34 tuple,
## genuine SKY/CHASM pins, hidden invariance.
const Owner := preload(
	"res://scripts/level_below_knowledge.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 18, "census 18")
	for r in rows:
		for k in ["content_class",
				"discovery_state", "host",
				"subject_fact", "knower_set",
				"per_knower_state",
				"learning_channel",
				"display_ceiling",
				"action_ceiling",
				"silhouette_form",
				"leakage_verdict",
				"inference_bound", "propagation",
				"persistence", "decay",
				"correction", "stale_action",
				"transfer", "player_entitlement",
				"dwarf_entitlement", "verify",
				"label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
	check(Owner.SKY == [178, 3, 0, 0], "SKY pin")
	check(Owner.CHASM == [250, 0, 0, 1],
		"CHASM pin")
	# Undiscovered: hidden presence changes
	# nothing, nothing identifiable.
	for c in Owner.CLASSES:
		var a = Owner.render(c, "undiscovered", false)
		var b = Owner.render(c, "undiscovered", true)
		check(a["form"] == b["form"],
			"hidden invariance " + c)
		check(not b["identifiable"],
			"undiscovered withheld " + c)
		check(Owner.render(c, "discovered", true)
			["identifiable"], "discovered shown " + c)
		check(not Owner.render(c, "partial", true)
			["identifiable"], "partial bounded " + c)
	check(not Owner.row("magma", "discovered")["ok"],
		"unknown class refused")
	check(not Owner.row("fluid", "guessed")["ok"],
		"unknown state refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_6_20_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=18")
	else:
		print("verify_prompt_6_20_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
