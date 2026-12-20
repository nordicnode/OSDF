extends SceneTree
## Prompt 12.45 gate. PASS PARTIAL naming
## VERIFY-31.2-mood-preemption while open.
const Owner = preload("res://scripts/mood_preemption_stack.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	if not g["strange_mood_pause_recenter"]:
		fails.append("mood pin")
	if not g["made_named_artifact_box"]:
		fails.append("artifact box pin")
	if not g["claimed_begun_pause_recenter"]:
		fails.append("claimed pin")
	if not g["strange_moods_raw_tag_dwarf"]:
		fails.append("raw tag pin")
	if not g["item_forbid_bind"]:
		fails.append("forbid pin")
	if g["mood_need_priority_evidenced"]:
		fails.append("need priority unevidenced")
	if g["mood_military_priority_evidenced"]:
		fails.append("military priority unevidenced")
	if g["claim_arbitration_evidenced"]:
		fails.append("claim unevidenced")
	if g["deferral_surface_evidenced"]:
		fails.append("surface unevidenced")
	# Census: 11 competing intents, full tuple,
	# needs separate rows never collapsed.
	var rows: Array = Owner.census()
	if rows.size() != 11:
		fails.append("census 11 got %d" % rows.size())
	for r in rows:
		if not r["ok"]: fails.append("row ok")
		for f in ["mood_does", "intent_may",
				"cadence", "clock", "surface"]:
			if String(r[f]).is_empty():
				fails.append("tuple " + f)
		if r["clock"].find("12.26") < 0:
			fails.append("clock cited")
	for need in ["hunger", "thirst", "sleep",
			"other_need"]:
		var n: Dictionary = Owner.row(need)
		if not n["ok"]: fails.append("need row " + need)
		if n["intent_may"] != "refuse":
			fails.append("need refused " + need)
	# Check legs: hungry past threshold, mid-job,
	# under military order, rival claim.
	var job: Dictionary = Owner.row("current_job")
	if job["mood_does"] != "preempt":
		fails.append("mood preempts job")
	if job["cadence"].find("immediately") < 0:
		fails.append("job cadence immediate")
	var mil: Dictionary = Owner.row("military_order")
	if mil["mood_does"] != "preempt":
		fails.append("mood preempts military")
	if mil["cadence"].find("never cancels") < 0 and \
			mil["cadence"].find("cannot cancel") < 0:
		fails.append("squad cannot cancel")
	var claim: Dictionary = Owner.claim(7, 100, 9, 200)
	if claim["winner"] != 7 or claim["loser"] != 9:
		fails.append("earlier claim wins")
	var tie: Dictionary = Owner.claim(9, 100, 7, 100)
	if tie["winner"] != 7:
		fails.append("tie stable id")
	if tie["tie_break"].find("14.31") < 0:
		fails.append("tie 14.31 cited")
	if claim["stealable"]:
		fails.append("claim never stolen")
	# Refusal routes: none cancels the mood.
	for route in Owner.REFUSALS.keys():
		var rf: Dictionary = Owner.refusal(route)
		if not rf["ok"]: fails.append("refusal ok")
		if rf["cancels_mood"]:
			fails.append("route cancels " + route)
	var ordinary: Dictionary = Owner.refusal(
		"ordinary_job_assignment")
	if ordinary["verdict"].find("never cancel") < 0:
		fails.append("ordinary job refused")
	# Restoration per ending class.
	for ending in ["success", "failure", "death",
			"refusal"]:
		var rs: Dictionary = Owner.restoration(ending)
		if not rs["ok"]:
			fails.append("restoration " + ending)
	var success: Dictionary = Owner.restoration("success")
	if success["verdict"].find("job pool") < 0:
		fails.append("success job pool")
	# Hazard rows printed and labelled.
	for h in ["mood_starved_by_needs",
			"mood_overrides_military_siege"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("candidate interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard faithful " + h)
	# Surface rows distinct, absence printed.
	var seen := {}
	for v in ["deferral", "refusal", "claim_waiting"]:
		var d: Dictionary = Owner.distinguish(v)
		if not d["ok"]: fails.append("distinguish ok")
		if d["surface"].find("no genuine surface") < 0:
			fails.append("absence printed " + v)
		seen[d["surface"]] = true
	if seen.size() != 3:
		fails.append("surface rows distinct")
	# Refusals.
	if Owner.row("bogus")["ok"]:
		fails.append("unknown intent")
	if Owner.claim(7, 100, 7, 100)["ok"]:
		fails.append("same claimant refused")
	if Owner.refusal("bogus")["ok"]:
		fails.append("unknown route")
	if Owner.restoration("bogus")["ok"]:
		fails.append("unknown ending")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if Owner.distinguish("bogus")["ok"]:
		fails.append("unknown verdict")
	if fails.is_empty():
		print("verify_prompt_12_45_gate PASS PARTIAL census 11 VERIFY-31.2-mood-preemption")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
