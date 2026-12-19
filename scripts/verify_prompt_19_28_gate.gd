extends SceneTree
## Prompt 19.28 gate PARTIAL naming
## VERIFY-33.12-stocks-title-scope. Marked goods of every
## title class/location, owner != possessor, counts/wealth/
## markers/row actions before and after transfer.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_title_scope.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	if O.rows().size() != 96:
		fails += 1; print("rows ", O.rows().size())
	# Marked fixture: every class, locations spread, prior
	# owner differs from possessor on every item.
	var items := [
		{"id": 1, "title_class": "communal", "qty": 10,
			"value": 5, "owner_id": 0, "possessor_id": 71},
		{"id": 2, "title_class": "personal", "qty": 3,
			"value": 100, "owner_id": 7, "possessor_id": 71},
		{"id": 3, "title_class": "foreign", "qty": 4,
			"value": 100, "owner_id": 900, "possessor_id": 71},
		{"id": 4, "title_class": "estate", "qty": 2,
			"value": 100, "owner_id": 8, "possessor_id": 72},
		{"id": 5, "title_class": "mood_gathered", "qty": 6,
			"value": 100, "owner_id": 9, "possessor_id": 9},
		{"id": 6, "title_class": "contested", "qty": 1,
			"value": 1000, "owner_id": -1, "possessor_id": 73},
		{"id": 7, "title_class": "communal", "qty": 5,
			"value": 5, "forbidden": true,
			"owner_id": 0, "possessor_id": 74},
	]
	var c: Dictionary = O.count_by_title(items)
	if c["communal"]["white"] != 10 \
			or c["communal"]["red"] != 5 \
			or c["communal"]["wealth"] != 75:
		fails += 1; print("communal ", c["communal"])
	for cls in ["personal", "foreign", "estate",
			"mood_gathered", "contested"]:
		if int(c[cls]["white"]) != 0 \
				or int(c[cls]["wealth"]) != 0 \
				or int(c[cls]["red"]) <= 0:
			fails += 1; print("noncommunal counted ", cls, c[cls])
	# Row actions: communal all granted; others refused except
	# interim zoom (foreign zoom refused, 19.16 merchant).
	for right in O.RIGHTS:
		if not O.row_action(items[0], right)["ok"]:
			fails += 1; print("communal refused ", right)
	for idx in [1, 3, 4, 5]:
		for right in ["forbid", "melt", "dump"]:
			if O.row_action(items[idx], right)["ok"]:
				fails += 1; print("nonowned action ", idx, right)
	if O.row_action(items[2], "zoom")["ok"]:
		fails += 1; print("foreign zoom granted")
	if not O.row_action(items[1], "zoom")["ok"]:
		fails += 1; print("personal zoom refused")
	if O.row_action(items[0], "nope")["ok"] \
			or O.row_action({"title_class": "nope"}, "zoom")["ok"]:
		fails += 1; print("unknown not refused")
	# Custody/claim alone never moves title.
	for ev in ["hauled", "containerised", "carried",
			"depot_moved", "claimed"]:
		var r: Dictionary = O.apply_event(items[2], ev)
		if not r["ok"] or r["title_moved"] \
				or r["title_class"] != "foreign":
			fails += 1; print("custody moved title ", ev, r)
	# Transfers: trade foreign->communal then counts/wealth
	# move; death personal->estate; estate claim; mood end;
	# dispute both ways; wrong-from refused.
	var t: Dictionary = O.apply_event(items[2], "trade_completes")
	if not t["ok"] or t["title_class"] != "communal":
		fails += 1; print("trade ", t)
	items[2]["title_class"] = t["title_class"]
	c = O.count_by_title(items)
	if c["communal"]["white"] != 14 \
			or c["foreign"]["red"] != 0 \
			or c["communal"]["wealth"] != 475:
		fails += 1; print("after trade ", c)
	var seq := [["personal", "owner_dies", "estate"],
		["estate", "estate_claimed_by_fortress", "communal"],
		["mood_gathered", "mood_completes", "communal"],
		["contested", "dispute_resolved_fortress", "communal"],
		["contested", "dispute_resolved_claimant", "foreign"],
		["communal", "citizen_claims_personal", "personal"]]
	for s in seq:
		var r2: Dictionary = O.apply_event(
			{"title_class": s[0]}, s[1])
		if not r2["ok"] or r2["title_class"] != s[2] \
				or not r2["title_moved"]:
			fails += 1; print("transfer ", s, r2)
	if O.apply_event(items[0], "trade_completes")["ok"] \
			or O.apply_event(items[0], "nope")["ok"]:
		fails += 1; print("bad transfer accepted")
	# Census completeness: every class/location/event row has
	# full tuple, hazards printed, labels interim.
	for r in O.rows():
		if str(r["owner_before"]) == "" \
				or str(r["owner_after"]) == "" \
				or str(r["label"]) \
					!= "candidate_interim_project_chosen_non_classic":
			fails += 1; print("row incomplete ", r)
	if O.HAZARDS.size() != 5:
		fails += 1; print("hazards")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	if reg.count("ID: VERIFY-33.12-stocks-title-scope") != 1:
		fails += 1; print("register count")
	print("verify_prompt_19_28_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
