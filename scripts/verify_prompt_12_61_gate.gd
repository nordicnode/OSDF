extends SceneTree
## Prompt 12.61 gate. PASS PARTIAL naming
## VERIFY-40.23-12-61-knowledge.
const Owner = preload("res://scripts/announcement_side_channels.gd")

func _init() -> void:
	var fails: Array = []
	var g: Dictionary = Owner.GENUINE
	for k in ["box_pauses_header", "p_pause_header",
			"r_recentre_header",
			"d_d_log_and_bottom_header",
			"token_count_339", "box_count_26",
			"ambush_hero_box_token",
			"strange_mood_pause_recenter_token",
			"megabeast_arrival_box_token",
			"cancel_job_plain_token",
			"citizen_death_token",
			"siege_header_word_capture",
			"civilian_alert_player_set_capture",
			"flags_file_configuration"]:
		if not g[k]: fails.append("pin " + k)
	for k in ["withheld_channel_behaviour_evidenced",
			"absence_inference_evidenced",
			"settings_flip_timing_evidenced",
			"retroactive_disclosure_evidenced",
			"sound_flash_dwarf_mode_evidenced",
			"in_game_settings_surface_evidenced"]:
		if g[k]: fails.append("unevidenced " + k)
	var c: Dictionary = Owner.census()
	if c["rows"] != 25 or c["impossible"] != 5 \
			or c["hazards"] != 3:
		fails.append("census 25/5/3")
	for ch in Owner.CHANNELS:
		for st in Owner.STATES:
			var r: Dictionary = Owner.row(ch, st)
			if not r["ok"]:
				fails.append("row ok " + ch + " " + st)
				continue
			for f in ["subject_fact_host", "knower_set",
					"learning_channel",
					"display_action_ceiling",
					"leakage_verdict", "propagation",
					"persistence_decay",
					"correction_channel", "save_load_fate",
					"withheld_behaviour", "inference_bound",
					"retroactive_disclosure", "alert_state"]:
				if String(r[f]).is_empty():
					fails.append("tuple " + f)
			if r["template"].find("70.34") < 0:
				fails.append("template cited")
			if (ch == "sound_flash") != bool(r["impossible"]):
				fails.append("impossible " + ch + " " + st)
	# Check legs: withheld vs announced vs absent,
	# settings flips, absence NCND.
	for ch in ["pause", "recentre", "siege_header"]:
		if not Owner.observe(ch, "withheld")["fires"]:
			fails.append("withheld leak fires " + ch)
		if not Owner.observe(ch, "announced")["fires"]:
			fails.append("announced fires " + ch)
		if Owner.observe(ch, "absent")["fires"]:
			fails.append("absent silent " + ch)
		if Owner.observe(ch, "settings_mid_event")["fires"]:
			fails.append("mid flip next only " + ch)
		if Owner.observe(ch, "settings_after_event")["fires"]:
			fails.append("after flip silent " + ch)
	var aw: Dictionary = Owner.observe("absence", "withheld")
	var aa: Dictionary = Owner.observe("absence", "absent")
	if aw["fires"] or aa["fires"] \
			or aw["inference_bound"] != aa["inference_bound"] \
			or not aw["absence_identical"]:
		fails.append("absence NCND identical")
	for st in Owner.STATES:
		var sf: Dictionary = Owner.observe("sound_flash", st)
		if sf["fires"] or not sf["impossible"]:
			fails.append("sound impossible " + st)
	for ch in Owner.CHANNELS:
		for st in Owner.STATES:
			var o: Dictionary = Owner.observe(ch, st)
			if o["retroactive_disclosure"] or o["alert_changed"]:
				fails.append("retro/alert " + ch + " " + st)
	if Owner.row("pause", "withheld")["leakage_verdict"] \
			.find("faithful leak") < 0:
		fails.append("pause leak labelled")
	if Owner.row("absence", "withheld")["leakage_verdict"] \
			.find("neither-confirm-nor-deny") < 0:
		fails.append("absence NCND labelled")
	for h in ["channel_betrays_withheld_beyond_row",
			"absence_confirms_non_occurrence",
			"settings_flip_discloses_past_hidden"]:
		var hz: Dictionary = Owner.hazard(h)
		if not hz["ok"]: fails.append("hazard ok")
		if hz["ruling"].find("repaired interim") < 0:
			fails.append("hazard ruling " + h)
		if hz["ruling"].find("VERIFY-flagged") < 0:
			fails.append("hazard candidate " + h)
	if Owner.row("bogus", "withheld")["ok"]:
		fails.append("unknown channel")
	if Owner.row("pause", "bogus")["ok"]:
		fails.append("unknown state")
	if Owner.observe("bogus", "withheld")["ok"]:
		fails.append("unknown observe")
	if Owner.hazard("bogus")["ok"]:
		fails.append("unknown hazard")
	if fails.is_empty():
		print("verify_prompt_12_61_gate PASS PARTIAL census 25 VERIFY-40.23-12-61-knowledge")
		quit(0)
	else:
		for f in fails: printerr("FAIL ", f)
		quit(1)
