extends SceneTree
## Prompt 16.4 gate PARTIAL: view-creature sub-views g/i/p/w,
## z status (St), Enter: View Activity in g. Interim mocks are
## project-chosen, non-classic behind the 8 VRF-16.4 rows; pinned
## legs exact. Neighbours 16.3/16.2/16.1 owners preserved.
func _init() -> void:
	var fails := 0
	var lines: Array[String] = []
	var M = load("res://scripts/view_creature_subviews.gd")
	if not M.validate().is_empty():
		fails += 1; lines.append("validate")
	var subj := {"id": 7, "name": "Urist McTest", "profession": "Miner",
		"alive": true}
	# g: name, occupation, skills col2/23, no-skills (none), footer.
	var g: Dictionary = M.general_frame(subj, [
		{"name": "Mining", "level": "Skilled"},
		{"name": "Armor User", "level": "Dabbling"}])
	var grows: Array = M.render_rows(g)
	if grows.size() != 25 or str(grows[0]).length() != 30:
		fails += 1; lines.append("g frame size")
	if not str(grows[0]).begins_with("Urist McTest - Gen"):
		fails += 1; lines.append("g header")
	if str(grows[1]).strip_edges() != "":
		fails += 1; lines.append("g row1 blank")
	if str(grows[2]).substr(15, 12) != "Urist McTest":
		fails += 1; lines.append("g name value col15")
	if str(grows[4]).substr(2, 6) != "Mining" \
			or str(grows[4]).substr(23, 7) != "Skilled":
		fails += 1; lines.append("g skill cols 2/23")
	var gfoot: Array = g["footer"]
	if gfoot != ["c: Combat b: Labor m: Misc",
			"Enter: View Activity",
			"g:Gen i:Inv p:Prf w:Wnd z:St",
			"ESC: Done f: Follow v: Next"]:
		fails += 1; lines.append("g footer pinned")
	var g0: Dictionary = M.general_frame(subj, [])
	if not str(M.render_rows(g0)[4]).substr(2, 6) == "(none)":
		fails += 1; lines.append("g no skills (none)")
	# b Labor on g route: On/Off col23, empty (none).
	var b: Dictionary = M.labor_frame(subj, [
		{"name": "Mining", "on": true},
		{"name": "Hauling", "on": false}])
	var brows: Array = M.render_rows(b)
	if str(brows[2]).substr(23, 2) != "On" \
			or str(brows[3]).substr(23, 3) != "Off":
		fails += 1; lines.append("b labor On/Off")
	if str(M.render_rows(M.labor_frame(subj, []))[2]).substr(2, 6) \
			!= "(none)":
		fails += 1; lines.append("b empty (none)")
	# i: worn/held/contaminant, marker col W-11 survives long name.
	var inv: Dictionary = M.inventory_frame(subj, [
		{"text": "a very long named copper breastplate of testing",
			"marker": "worn"},
		{"text": "copper pick", "marker": "held"},
		{"text": "bloodstains", "marker": ""}])
	var irows: Array = M.render_rows(inv)
	if str(irows[2]).substr(19, 6) != "(worn)":
		fails += 1; lines.append("i marker survives truncation")
	if str(irows[3]).substr(19, 6) != "(held)":
		fails += 1; lines.append("i held marker")
	if str(irows[4]).substr(19).strip_edges() != "":
		fails += 1; lines.append("i contaminant blank marker")
	if inv["footer"] != ["g:Gen i:Inv p:Prf w:Wnd z:St",
			"ESC: Done f: Follow v: Next"]:
		fails += 1; lines.append("i footer no Enter leg")
	if str(M.render_rows(M.inventory_frame(subj, []))[2]) \
			.substr(2, 6) != "(none)":
		fails += 1; lines.append("i empty (none)")
	# p: child pinned line, no l/e legs; adult VERIFY, e expel.
	var child := {"id": 8, "name": "Kid", "profession": "Child",
		"alive": true, "is_child": true}
	var p: Dictionary = M.preferences_frame(child)
	if not str(M.render_rows(p)[2]).begins_with(
			"A child does as it pleases!"):
		fails += 1; lines.append("p child pinned line")
	for fl in p["footer"]:
		if str(fl).contains("l:") or str(fl).contains("e:"):
			fails += 1; lines.append("p child l/e leg present")
	var pa: Dictionary = M.preferences_frame(subj)
	if not bool(pa.get("adult_body_verify", false)):
		fails += 1; lines.append("p adult body not VERIFY")
	var pafoot := " ".join(pa["footer"])
	if not pafoot.contains("e: Expel") \
			or pafoot.contains("work animals") \
			or not pafoot.contains("a: Pet") \
			or not pafoot.contains("l: Profession"):
		fails += 1; lines.append("p adult interim legs")
	# w: 5 interim states, cols 2/21, palette colours, no Enter.
	var w: Dictionary = M.wounds_frame(subj, [
		{"name": "head", "state": "unharmed"},
		{"name": "left arm", "state": "minor"},
		{"name": "right leg", "state": "serious"},
		{"name": "left hand", "state": "critical"},
		{"name": "right foot", "state": "healed"}])
	var wrows: Array = M.render_rows(w)
	if str(wrows[2]).substr(2, 4) != "head" \
			or str(wrows[2]).substr(21, 8) != "Unharmed":
		fails += 1; lines.append("w cols 2/21")
	var want_fg := ["white", "yellow", "light red", "red",
		"light grey"]
	var got_fg: Array = []
	for seg in w["segments"]:
		if str(seg["kind"]) == "interim-body-part":
			got_fg.append(str(seg["fg"]))
	if got_fg != want_fg:
		fails += 1; lines.append("w colour scale %s" % str(got_fg))
	if " ".join(w["footer"]).contains("Enter"):
		fails += 1; lines.append("w footer Enter leg present")
	# z: pinned status surface, no k Kills pinned, fullscreen.
	var z: Dictionary = M.status_frame(subj, 3)
	var ztext := "\n".join(M.render_rows(z))
	for needle in ["Urist McTest, Miner", "Owned Objects: 3",
			"Set Follow Hotkey (F1 etc.): None",
			"Enter: Thoughts and preferences",
			"r: Relationships", "y: Customize"]:
		if not ztext.contains(needle):
			fails += 1; lines.append("z missing " + needle)
	if ztext.contains("k: Kills"):
		fails += 1; lines.append("z k Kills pinned")
	if not bool(z.get("fullscreen", false)):
		fails += 1; lines.append("z not fullscreen")
	# Enter: View Activity g only, contents VERIFY, no job frame.
	var act: Dictionary = M.view_activity("g")
	if not bool(act["available"]) \
			or not bool(act["contents_verify"]) \
			or not (act["segments"] as Array).is_empty():
		fails += 1; lines.append("activity g contents VERIFY")
	for t in ["i", "p", "w", "z"]:
		if bool(M.view_activity(t)["available"]):
			fails += 1; lines.append("activity available from " + t)
	# Switching keeps creature, cursor, pause; dead refused (16.6).
	var st := {"tab": "g", "subject_id": 7, "cursor_x": 4,
		"cursor_y": 9, "paused": true}
	var st2: Dictionary = M.switch_tab(st, "w")
	if int(st2["subject_id"]) != 7 or int(st2["cursor_x"]) != 4 \
			or int(st2["cursor_y"]) != 9 \
			or not bool(st2["paused"]) or str(st2["tab"]) != "w":
		fails += 1; lines.append("switch preserves state")
	var dead := {"id": 9, "name": "Corpse", "alive": false}
	var df: Dictionary = M.general_frame(dead, [])
	if not bool(df["invalid_subject"]) or bool(df["actionable"]):
		fails += 1; lines.append("dead subject presented live")
	# Nickname boundary: 32 accepted, 33rd refused (interim).
	if not M.nickname_accepted("x".repeat(32)) \
			or M.nickname_accepted("x".repeat(33)):
		fails += 1; lines.append("nickname 32/33")
	var app: Dictionary = M.nickname_append("x".repeat(32), "y")
	if bool(app["accepted"]) or str(app["text"]).length() != 32:
		fails += 1; lines.append("nickname 33rd append")
	# Persistence exact: frame/state survive duplicate round-trip.
	var gcopy: Dictionary = g.duplicate(true)
	if M.render_rows(gcopy) != grows or gcopy["footer"] != gfoot:
		fails += 1; lines.append("persistence exact")
	# Negative controls: no invented classic claims in source.
	var src: String = FileAccess.get_file_as_string(
		"res://scripts/view_creature_subviews.gd")
	for tok in ["work animals route", "z profile panel",
			"Enter job panel", "hover_card", "click_to_inspect"]:
		if src.contains(tok):
			fails += 1; lines.append("token " + tok)
	if not src.contains("project-chosen, non-classic"):
		fails += 1; lines.append("interim unlabelled")
	# Neighbours preserved: 16.3, 16.2/16, 16.1 owners validate.
	var n163 = load("res://scripts/building_contents.gd")
	if not n163.validate().is_empty():
		fails += 1; lines.append("16.3 neighbour")
	var n162 = load("res://scripts/inspection_modes.gd")
	if not n162.validate().is_empty():
		fails += 1; lines.append("16.2 neighbour")
	var n161 = load("res://scripts/view_mode_actions.gd")
	if not n161.validate().is_empty():
		fails += 1; lines.append("16.1 neighbour")
	# Register: 8 VRF rows once each.
	var reg: String = FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for rid in M.VRF_IDS:
		if reg.count("ID: " + rid) != 1:
			fails += 1; lines.append("register " + rid)
	lines.append("census=%s" % str(M.census()))
	print("verify_prompt_16_4_gate %s fails=%d" % [
		"PASS PARTIAL" if fails == 0 else "FAIL", fails])
	for l in lines:
		print("  " + l)
	quit(1 if fails > 0 else 0)
