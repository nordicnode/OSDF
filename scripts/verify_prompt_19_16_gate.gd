extends SceneTree
## Prompt 19.16 gate PARTIAL: VRF-19.16 rows open.
func _init() -> void:
	var fails := 0
	var O = load("res://scripts/stocks_scope_staleness.gd")
	if not O.validate().is_empty():
		fails += 1; print("validate ", O.validate())
	var items := [
		{"id": 1, "kind": "bar", "count": 37},
		{"id": 2, "kind": "bar", "count": 50, "revealed": false},
		{"id": 3, "kind": "bar", "count": 20, "owner": "merchant"},
		{"id": 4, "kind": "sword", "count": 1, "owner": "invader"},
		{"id": 5, "kind": "drink", "count": 25, "contained": true},
		{"id": 6, "kind": "axe", "count": 1, "artifact": true,
			"discovered": false},
		{"id": 7, "kind": "bed", "count": 2, "off_map": true},
	]
	var bars := {}
	for r in O.rows(items, 5):
		if r["label"] == "Bars": bars = r
	# Unrevealed 50 excluded; merchant 20 red, never white.
	if int(bars["white"]) != 37 or int(bars["red"]) != 20:
		fails += 1; print("scope bars ", bars)
	# Live, not stale: steal/destroy/create enter immediately.
	items[0]["count"] = 7
	for r in O.rows(items, 5):
		if r["label"] == "Bars" and int(r["white"]) != 7:
			fails += 1; print("live count ", r)
	# Rounded vs stale distinct: level1 37 -> 40?, no as-of marker.
	items[0]["count"] = 37
	for r in O.rows(items, 1):
		if r["label"] == "Bars" and (r["display"] != "40?" \
				or r["as_of"] != "" or r["stale_marker"] != ""):
			fails += 1; print("rounded display ", r)
	# Zoom withheld for unrevealed/merchant/unknown artifact.
	if O.zoom_allowed(items[1]) or O.zoom_allowed(items[2]) \
			or O.zoom_allowed(items[5]) or not O.zoom_allowed(items[0]):
		fails += 1; print("zoom scope")
	# Precision deteriorates with change, restored by records work.
	if int(O.precision_step(5, 5, 500, false)["level"]) != 4 \
			or int(O.precision_step(1, 5, 500, false)["level"]) != 1 \
			or int(O.precision_step(2, 5, 0, true)["level"]) != 3 \
			or int(O.precision_step(5, 5, 0, true)["level"]) != 5:
		fails += 1; print("precision step")
	# Appraisal scope excludes merchant/unrevealed/off-map/invader.
	var ids := []
	for it in O.appraisal_items(items): ids.append(int(it["id"]))
	if ids != [1, 5]:
		fails += 1; print("appraisal ids ", ids)
	# Shell wealth uses appraisal scope (merchant value excluded).
	var Shell = load("res://scripts/status_stocks_shell.gd")
	var w: Dictionary = Shell.wealth([
		{"kind": "bar", "count": 2, "value": 100},
		{"kind": "bar", "count": 9, "value": 100, "owner": "merchant"},
		{"kind": "bar", "count": 9, "value": 100, "revealed": false}],
		[{"species": "dwarf", "profession": "Broker"}])
	if int(w["created"]) != 200:
		fails += 1; print("shell wealth scope ", w)
	# Consumer trust: no negative stock, manager reads displayed.
	var trust := {}
	for r in O.CONSUMER_TRUST: trust[r[0]] = r
	if trust["manager_conditions"][1] != "displayed_precision_count" \
			or "no negative stock" not in str(trust["kitchen_permissions"][2]):
		fails += 1; print("consumer trust")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	for id in O.REGISTER_IDS:
		if reg.count("ID: " + id) != 1:
			fails += 1; print("register ", id, " ", reg.count("ID: " + id))
	if O.consumer_status()["status"] != "PARTIAL":
		fails += 1; print("consumer status")
	print("verify_prompt_19_16_gate ",
		"PASS PARTIAL" if fails == 0 else "FAIL", " fails=", fails)
	quit(1 if fails else 0)
