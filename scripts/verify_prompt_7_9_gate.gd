extends SceneTree
## Prompt 7.9 gate PASS PARTIAL: 5x5 census,
## full 70.26 tuple, outcome invariance across
## zoom/follow/zoom-to states, stack
## conservation, source-independent landing.
const Owner := preload(
	"res://scripts/camera_zoom_fidelity.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		if fails <= 20:
			print("FAIL: ", msg)

func _init() -> void:
	var rows: Array = Owner.census()
	check(rows.size() == 25, "census 25")
	var seen := {}
	for r in rows:
		seen[r["class"] + "/" + r["transition"]] = true
		for k in ["class", "transition", "host",
				"template", "representation_before",
				"representation_after", "grain",
				"cadence_tier",
				"materialisation_trigger",
				"dematerialisation_trigger",
				"loss_ledger",
				"count_vs_individual_boundary",
				"conservation_equation", "trigger",
				"sampling", "carried", "remainder",
				"observable", "actions",
				"observation_mints_fact",
				"verify", "label"]:
			check(r.has(k) and str(r[k]) != "",
				"tuple field " + k)
		check(r["verify"] == "VERIFY-34.17-scale",
			"verify row")
		check(r["label"] == Owner.LABEL, "label")
		check("70.26" in r["template"], "template cited")
		check("14.37" in r["cadence_tier"],
			"cadence cited")
		check("7.6" in r["host"], "host cited")
		check(r["representation_before"] \
			== r["representation_after"],
			"representation invariant")
		check(not r["observation_mints_fact"],
			"observation mints no fact")
		check(r["actions"][
			"simulation_couple_fidelity_to_view"] \
			== "refused", "fidelity coupling refused")
		check(r["actions"][
			"renderer_aggregate_glyphs"] == "refused",
			"aggregation refused")
		check(r["actions"]["renderer_show_count"] \
			== "refused", "count label refused")
	check(seen.size() == 25, "every class x transition")
	# Genuine pins.
	check(Owner.GENUINE["zoom_speed"] == 10,
		"ZOOM_SPEED pin")
	check(Owner.GENUINE["zoom_in"] \
		== "REPEAT_SLOW BUTTON:0:5", "zoom in pin")
	check(Owner.GENUINE["zoom_out"] \
		== "REPEAT_SLOW BUTTON:0:4", "zoom out pin")
	check(Owner.GENUINE["zoom_reset"] \
		== "REPEAT_NOT SYM:0:F10", "zoom reset pin")
	check(Owner.GENUINE["zoom_to_binds"].size() == 12,
		"zoom-to binds 12")
	check(Owner.GENUINE["zoom_to_binds"][
		"MILITARY_ZOOM"] == "c", "military zoom pin")
	check(Owner.GENUINE["zoom_to_binds"][
		"ANNOUNCE_ZOOM_2"] == "x", "announce2 pin")
	for k in ["aggregation_evidenced",
			"stacking_display_evidenced",
			"count_labels_evidenced",
			"landing_scale_evidenced",
			"fidelity_coupling_evidenced"]:
		check(not Owner.GENUINE[k], k + " unevidenced")
	# Outcome invariance: every zoom state,
	# follow/zoom-to/hold sequences alike.
	var base = Owner.simulate(12345, [0], 500)
	for seq in [[-100], [100], [-100, 0, 100, -50],
			[10, 10, 10], [0, -200, 200, 0]]:
		var s = Owner.simulate(12345, seq, 500)
		check(s["ok"] and s["outcome_hash"] \
			== base["outcome_hash"]
			and s["units"] == base["units"]
			and not s["fidelity_coupled"],
			"outcome invariant " + str(seq))
	# Stack conservation, marked remainder.
	for n in [0, 1, 2, 17]:
		var d = Owner.stack_display(n)
		check(d["ok"] and d["conserved"]
			and d["drawn_glyphs"] \
				+ d["hidden_stacked"] == n
			and d["count_label"] \
				== "explicitly absent",
			"stack conserved " + str(n))
	# Landing scale same from every source.
	for src in Owner.GENUINE["zoom_to_binds"]:
		var l = Owner.landing_scale(src, -30)
		check(l["ok"] and l["landing_zoom_steps"] == -30
			and not l["source_dependent"],
			"landing scale " + src)
	# Negatives.
	check(not Owner.row("ghost", "zoom_in")["ok"],
		"unknown class refused")
	check(not Owner.row("zoom_levels", "ghost")["ok"],
		"unknown transition refused")
	check(not Owner.simulate(1, [], 10)["ok"],
		"empty zoom seq refused")
	check(not Owner.simulate(1, [0], -1)["ok"],
		"negative ticks refused")
	check(not Owner.stack_display(-1)["ok"],
		"negative stack refused")
	check(not Owner.landing_scale("NOWHERE", 0)["ok"],
		"unknown source refused")
	check(Owner.hazards().size() == 4, "hazards 4")
	for hz in Owner.hazards():
		check(hz[1] == "repaired-interim",
			"hazard label")
	if fails == 0:
		print("verify_prompt_7_9_gate PASS PARTIAL ",
			Owner.VERIFY_ROW, " census=25")
	else:
		print("verify_prompt_7_9_gate FAIL ", fails)
	quit(0 if fails == 0 else 1)
