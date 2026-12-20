extends SceneTree
## Prompt 12.40 gate. PASS PARTIAL only:
## VERIFY-29.11-ghost-speech open.
const Owner := preload("res://scripts/ghost_signalling.gd")
var fails := 0
func check(cond: bool, msg: String) -> void:
	if not cond:
		fails += 1
		print("FAIL: ", msg)
func _init() -> void:
	var rows := Owner.census()
	check(rows.size() == 25, "census 5 rows + 15 signals + 5 remedies")
	for r in rows:
		check(r["ok"] and r["label"].contains("non-classic"), "labelled")
	check(Owner.GENUINE["ghost_attack_token"], "GHOST_ATTACK pin")
	check(not Owner.GENUINE["ghost_attack_pause"], "no pause")
	check(Owner.GENUINE["building_toppled_by_ghost_token"], "topple pin")
	check(not Owner.GENUINE["appearance_token"], "no appearance token")
	check(not Owner.GENUINE["laid_to_rest_token"], "no laid-to-rest token")
	check(Owner.GENUINE["slab_craft_build_binds"], "slab binds pin")
	check(Owner.GENUINE["coffin_burial_bind"], "coffin burial pin")
	check(not Owner.GENUINE["ghost_speech_evidenced"], "speech un-baked")
	check(not Owner.GENUINE["slab_must_name_ghost_evidenced"],
		"slab naming interim")
	for c in Owner.CLASSES:
		var r := Owner.row(c)
		check(r["ok"], "row " + c)
		for k in ["source", "channel", "range", "occlusion",
				"eligible", "delay", "failure", "conveys",
				"announcement"]:
			check(r.has(k), "tuple " + c + " " + k)
		check(r["channel"].contains("faithful candidate") \
			or c == "violent", "faithful candidate " + c)
		check(Owner.signal_act(c, "pet")["verdict"] \
			== "behaviour_only_no_knowledge", "pet no knowledge " + c)
		check(Owner.signal_act(c, "asleep_citizen")["verdict"] \
			== "nothing_until_waking", "asleep nothing " + c)
		check(Owner.signal_act(c, "visitor")["verdict"] \
			== "presence_and_identity_at_most", "visitor capped " + c)
	# Check leg: accusing ghost, eligible vs ineligible.
	check(Owner.signal_act("accusing", "citizen")["verdict"] \
		== "full_ceiling", "accusing citizen full ceiling interim")
	check(Owner.signal_act("accusing", "child")["verdict"] \
		== "presence_and_identity_at_most", "accusing child capped")
	check(Owner.signal_act("silent", "citizen")["verdict"] \
		== "presence_and_identity_at_most", "silent never accuses")
	# Remedies in turn: inscribed slab and burial lay to rest
	# silently; uninscribed/wrong-name do nothing.
	check(Owner.remedy("inscribed_slab_named")["verdict"] \
		== "laid_to_rest_silent", "inscribed slab silent rest")
	check(Owner.remedy("burial_coffin")["verdict"] \
		== "laid_to_rest_silent", "burial silent rest")
	check(Owner.remedy("uninscribed_slab")["verdict"] \
		== "no_effect_uninscribed_interim", "uninscribed no effect")
	check(Owner.remedy("wrong_name_slab")["verdict"] \
		== "no_effect_wrong_dwarf", "wrong name no effect")
	check(Owner.remedy("destroyed_memorial")["verdict"] \
		== "haunting_resumes_interim", "destroyed resumes interim")
	check(Owner.remedy("inscribed_slab_named")["announcement"] \
		.contains("silence genuine"), "no confirmation line")
	check(not Owner.row("bogus")["ok"], "unknown class refused")
	check(not Owner.signal_act("accusing", "omniscient")["ok"],
		"omniscient perceiver refused")
	check(not Owner.remedy("exorcism")["ok"], "unknown remedy refused")
	if fails == 0:
		print("verify_prompt_12_40_gate PASS PARTIAL census=25 VERIFY-29.11-ghost-speech open")
		quit(0)
	else:
		print("verify_prompt_12_40_gate FAIL count=", fails)
		quit(1)
