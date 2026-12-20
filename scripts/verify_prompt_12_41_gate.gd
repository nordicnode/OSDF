extends SceneTree
## Prompt 12.41 gate. PASS PARTIAL only:
## VERIFY-30.1-mood-material-exactness open.
const Owner := preload("res://scripts/mood_demand_exactness.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 21, "census 8 classes + 8 states + 5 fates")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled")
	check(Owner.GENUINE["strange_mood_token"], "STRANGE_MOOD pin")
	check(Owner.GENUINE["strange_mood_pause"], "mood pause pin")
	check(not Owner.GENUINE["strange_mood_box"], "mood no BOX")
	check(Owner.GENUINE["made_artifact_box"], "MADE_ARTIFACT BOX pin")
	check(Owner.GENUINE["mood_building_claimed_token"], "claimed pin")
	check(Owner.GENUINE["artifact_begun_token"], "begun pin")
	check(Owner.GENUINE["strange_moods_raw_tag"], "raw tag pin")
	check(not Owner.GENUINE["demand_list_evidenced"], "no demand list baked")
	check(not Owner.GENUINE["exactness_evidenced"], "exactness interim")
	check(not Owner.GENUINE["delivered_fate_evidenced"], "fate interim")
	for c in Owner.CLASSES:
		var r := Owner.row(c)
		check(r["ok"], "row " + c)
		for k in ["input", "consumer", "exactness", "retained",
				"waste", "provenance", "demand_text"]:
			check(r.has(k), "tuple " + c + " " + k)
		check(r["exactness"].contains("faithful candidate"),
			"hazard row " + c)
	# Check leg: exact vs category offers.
	check(Owner.offer("metal", "plain", true, true, true)["verdict"]
		== "satisfies", "exact match satisfies")
	check(Owner.offer("metal", "plain", true, false, true)["verdict"]
		== "refused_category_substitute_for_exact_demand",
		"category substitute refused for exact demand")
	check(Owner.offer("metal", "plain", false, false, true)["verdict"]
		== "satisfies", "category demand accepts category")
	check(Owner.offer("stone", "plain", false, false, false)["verdict"]
		== "refused_wrong_category", "wrong category refused")
	# Protected states never consumed, even exact match.
	for s in ["forbidden", "owned", "worn_or_wielded",
			"already_worked", "artifact"]:
		check(Owner.offer("gem", s, true, true, true)["verdict"]
			== "refused_protected_state", "protected " + s)
	check(Owner.offer("cloth", "containerised", false, false, true)["verdict"]
		== "satisfies", "containerised eligible interim")
	var dec := Owner.offer("wood", "decorated", false, false, true)
	check(dec["verdict"] == "satisfies", "decorated eligible interim")
	check(dec["eligibility"].contains("consumed whole"),
		"decorated consumed whole printed")
	# Delivered fate per outcome, partial first-class.
	check(Owner.fate("success")["verdict"].contains("consumed"),
		"success consumed")
	for k in ["failure", "dwarf_death", "workshop_destruction",
			"partial_then_failure"]:
		check(Owner.fate(k)["verdict"].contains("unclaimed"),
			"fate unclaimed " + k)
		check(Owner.fate(k)["waste"].contains("faithful candidate"),
			"stranded hazard row " + k)
	check(not Owner.row("adamantine_demand")["ok"],
		"unknown class refused")
	check(not Owner.offer("metal", "equipped_by_ghost", false,
		false, true)["ok"], "unknown state refused")
	check(not Owner.fate("ascension")["ok"], "unknown outcome refused")
	if fails == 0:
		print("verify_prompt_12_41_gate PASS PARTIAL census=21 VERIFY-30.1-mood-material-exactness open")
		quit(0)
	else:
		print("verify_prompt_12_41_gate FAIL count=", fails)
		quit(1)
