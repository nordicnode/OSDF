extends SceneTree
## Prompt 6.22 gate PASS PARTIAL: census
## 4 effects x 7 sources x 5 spread x 6 steps,
## genuine ignition pins, cutoff discipline.
const Owner := preload(
	"res://scripts/plant_fire_attribution.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 840, "census 840")
	var lawful := 0
	for r in rows:
		for k in ["effect", "source",
				"spread_condition", "spread_step",
				"host", "verdict", "effect_class",
				"direct_cause", "indirect_causes",
				"environmental_cause",
				"intervening_agents",
				"chain_length_cutoff",
				"counterfactual_shared",
				"no_cause_unknown",
				"credit_blame_liability",
				"persistence_correction_decay",
				"save_load_mode_fate", "surface",
				"verify", "label"]:
			check(r.has(k), "tuple field " + k)
		check(r["verify"] == Owner.VERIFY_ROW,
			"verify row")
		if r["verdict"] == "lawful":
			lawful += 1
		# Designator never takes cutter credit.
		if r["effect"] == "felling" \
				and r["verdict"] == "lawful":
			check("cutter direct credit" in \
				r["credit_blame_liability"],
				"felling credit cutter")
		# Beyond cutoff never igniter's.
		if r["effect"] == "spread_damage" \
				and r["verdict"] == "lawful" \
				and r["spread_step"] > Owner.CUTOFF \
				and r["source"] not in \
					["no_cause", "unknown"]:
			check(r["credit_blame_liability"] \
				.begins_with("environment beyond"),
				"beyond cutoff environment")
	print("lawful rows=", lawful)
	# felling 2 + harvest 2 + burning 5x5
	# + spread 5 sources x 4 spread x 5 steps
	check(lawful == 2 + 2 + 25 + 100,
		"lawful count exact")
	check(Owner.GENUINE["wood_ignite_point"] \
		== 10508, "ignite pin")
	check(Owner.GENUINE["announcements"] == 339,
		"announcements pin")
	check(not Owner.GENUINE[
		"lightning_ignition_evidenced"],
		"lightning unevidenced")
	# Attribution behaviour + negatives.
	var within = Owner.attribute("spread_damage",
		"named_igniter", "fuel", Owner.CUTOFF)
	check(within["ok"] and within["within_cutoff"],
		"at cutoff igniter")
	var beyond = Owner.attribute("spread_damage",
		"named_igniter", "fuel", Owner.CUTOFF + 1)
	check(beyond["ok"] \
		and not beyond["within_cutoff"] \
		and beyond["recipient"].begins_with(
			"environment"), "past cutoff environment")
	check(Owner.attribute("felling", "cutter",
		"none", 0)["ok"], "felling lawful")
	check(not Owner.attribute("felling", "cutter",
		"fuel", 1)["ok"], "felling spread refused")
	check(not Owner.attribute("burning", "cutter",
		"none", 0)["ok"], "cutter ignition refused")
	check(not Owner.attribute("spread_damage",
		"named_igniter", "none", 1)["ok"],
		"spread without condition refused")
	check(not Owner.row("felling", "ghost",
		"none", 0)["ok"], "unknown source refused")
	check(not Owner.row("felling", "cutter",
		"none", 99)["ok"], "unknown step refused")
	# No-cause distinct from unknown.
	check(Owner.row("burning", "no_cause", "none",
		0)["no_cause_unknown"] \
		== "explicit no-cause", "no-cause marking")
	check(Owner.row("burning", "unknown", "none",
		0)["no_cause_unknown"] == "unknown",
		"unknown marking")
	# Second ignition own head.
	check(Owner.second_ignition("a", "b")["ok"],
		"second head separate")
	check(not Owner.second_ignition("a", "a")["ok"],
		"inheritance refused")
	check(not Owner.second_ignition("", "b")["ok"],
		"unnamed head refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_6_22_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=840")
	else:
		print("verify_prompt_6_22_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
