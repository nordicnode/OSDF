extends SceneTree

## Prompt 2.12 gate: reveal partition, tile revealed,
## contents known and knower set separate. Self-test
## plus staged in-memory reveal, unseen-change,
## withhold-then-grant report and correction legs,
## PARTIAL naming VERIFY-40.15-2-12-knowledge and
## Prompt 70.34. No fixture files written, no player
## save, gamelog, legends or records touched.

const Owner := preload(
	"res://scripts/reveal_partition_knowledge.gd")

var fails := 0


func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)


func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 48, "48 census rows")
	check(int(v["impossible"]) == 17, "17 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field), "tuple field %s %s" % [
				field, String(row["id"])])
		check(String(row["verify_id"]) == Owner.VERIFY_ROW,
			"verify id " + String(row["id"]))
	# Census diffed against shipped host tokens.
	var sim_src := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(sim_src.contains("const FLAG_REVEALED"),
		"host 2.3 flag token exists")
	var fresh_src := FileAccess.get_file_as_string(
		"res://scripts/revealed_content_freshness.gd")
	check(fresh_src.contains("VRF-2.5-revealed-freshness"),
		"neighbour 2.5 token exists")
	check(Owner.silent_sharing_refused(),
		"silent sharing hazard refused")
	check(Owner.unseen_update_refused("individual_dwarf"),
		"unseen update refused in-world")
	check(not Owner.unseen_update_refused("player"),
		"player live entitled per 2.5")

	var k = Owner.new()
	# Geometry learned grants no contents or occupants,
	# and one knower's reveal grants no other knower.
	check(bool(k.learn_direct("t1", "geometry",
		"individual_dwarf", "d1", "wall", 100, true)["ok"]),
		"dwarf learns geometry")
	check(k.record_for("t1", "contents", "individual_dwarf",
		"d1", 100)["effective_state"] == "unknown",
		"geometry grants no contents")
	check(k.record_for("t1", "occupants", "individual_dwarf",
		"d1", 100)["effective_state"] == "unknown",
		"geometry grants no occupants")
	for knower in ["player", "fortress", "civilisation"]:
		check(k.record_for("t1", "geometry", knower, "x",
			100)["effective_state"] == "unknown",
			"no silent sharing to " + knower)
	check(not bool(k.learn_direct("t1", "contents",
		"individual_dwarf", "d1", "gold", 100, false)["ok"]),
		"no sight, no direct learning")

	# Contents change unseen: dwarf snapshot goes stale,
	# never updates; player revealed reads live, player
	# unrevealed is neither-confirm-nor-deny.
	k.learn_direct("t1", "contents", "individual_dwarf",
		"d1", "granite boulder", 100, true)
	var stale: Dictionary = k.surface("t1", "contents",
		"individual_dwarf", "d1", 150, "gold nugget", true)
	check(stale["presentation"] == "stale_value",
		"unseen change leaves stale belief")
	check(String(stale["text"]).contains("granite boulder")
		and not String(stale["text"]).contains("gold"),
		"stale surface never live truth")
	var player_live: Dictionary = k.surface("t1", "contents",
		"player", "player", 150, "gold nugget", true)
	check(player_live["presentation"] == "live"
		and player_live["text"] == "gold nugget",
		"player revealed live per 2.5")
	var player_hidden: Dictionary = k.surface("t1",
		"contents", "player", "player", 150, "gold nugget",
		false)
	check(player_hidden["presentation"] == "undiscovered"
		and not String(player_hidden["text"]).contains("gold"),
		"player unrevealed neither-confirm-nor-deny")

	# Absent versus undiscovered versus discovered.
	k.learn_direct("t2", "contents", "individual_dwarf",
		"d1", "absent", 100, true)
	var absent: Dictionary = k.surface("t2", "contents",
		"individual_dwarf", "d1", 100, "absent", true)
	var undiscovered: Dictionary = k.surface("t9", "contents",
		"individual_dwarf", "d1", 100, "gold nugget", true)
	check(absent["presentation"] == "absent",
		"known absent is absent")
	check(undiscovered["presentation"] == "undiscovered"
		and absent["text"] != undiscovered["text"],
		"absent distinct from undiscovered")

	# Withhold then grant report: private sight stays
	# private, withheld text leaks nothing, delivery
	# after rowed delay exactly once, stale as-of.
	k.learn_direct("t1", "occupants", "individual_dwarf",
		"d1", "goblin", 100, true)
	var enq: Dictionary = k.enqueue_report(
		"individual_dwarf", "d1", "fortress", "fort",
		"t1", "occupants", 110, "report", true)
	check(bool(enq["ok"]), "withheld report enqueued")
	check(k.advance(1000).is_empty(),
		"withheld report never delivers")
	var withheld_surface: Dictionary = k.surface("t1",
		"occupants", "fortress", "fort", 1000, "goblin",
		true)
	check(withheld_surface["text"]
		== undiscovered["text"],
		"withheld text identical to undiscovered")
	var grant: Dictionary = k.grant_report(int(enq["id"]),
		1000)
	check(bool(grant["ok"])
		and int(grant["due_tick"]) == 1010,
		"grant starts rowed 10 tick delay")
	check(k.advance(1009).is_empty(),
		"report not early")
	var delivered: Array = k.advance(1010)
	check(delivered.size() == 1, "report delivers at due tick")
	var fort_rec: Dictionary = k.record_for("t1", "occupants",
		"fortress", "fort", 1010)
	check(fort_rec["effective_state"] == "stale_as_of"
		and fort_rec["value"] == "goblin"
		and int(fort_rec["as_of"]) == 100,
		"fortress stale as-of source observation")
	check(k.advance(2000).is_empty(),
		"report delivery exactly once")

	# Report to civilisation delay, rumour distortion,
	# false belief correction by direct sight.
	var civ_enq: Dictionary = k.enqueue_report("fortress",
		"fort", "civilisation", "civ", "t1", "occupants",
		1010, "report", false)
	check(int(civ_enq["due_tick"]) == 1110,
		"civilisation report delay 100")
	k.advance(1110)
	check(k.record_for("t1", "occupants", "civilisation",
		"civ", 1110)["effective_state"] == "stale_as_of",
		"civilisation report stale not false")
	k.learn_direct("t3", "occupants", "individual_dwarf",
		"d2", "cat", 100, true)
	k.enqueue_report("individual_dwarf", "d2",
		"individual_dwarf", "d3", "t3", "occupants", 100,
		"rumour", false, 2)
	k.advance(199)
	check(k.record_for("t3", "occupants", "individual_dwarf",
		"d3", 199)["effective_state"] == "unknown",
		"rumour delay 50 per hop not early")
	k.advance(200)
	var rumoured: Dictionary = k.record_for("t3",
		"occupants", "individual_dwarf", "d3", 200)
	check(rumoured["effective_state"] == "believed_false",
		"rumour occupants believed_false")
	k.learn_direct("t3", "occupants", "individual_dwarf",
		"d3", "cat", 210, true)
	check(k.record_for("t3", "occupants", "individual_dwarf",
		"d3", 210)["effective_state"] == "known",
		"false belief corrected by direct sight")
	check(not bool(k.enqueue_report("individual_dwarf", "d2",
		"individual_dwarf", "d3", "t3", "occupants", 210,
		"rumour", false, 4)["ok"]),
		"rumour hops beyond bound refused")
	check(not bool(k.enqueue_report("individual_dwarf",
		"ghost", "fortress", "fort", "t3", "occupants",
		210, "report", false)["ok"]),
		"report from unknown source refused")

	# Legends channel and impossible rows.
	check(bool(k.learn_legends("t4", "geometry", "player",
		"player", "mountain hall", 50)["ok"]),
		"player legends geometry believed")
	check(k.record_for("t4", "geometry", "player", "player",
		500)["effective_state"] == "believed_true",
		"legends believed_true historical")
	check(not bool(k.learn_legends("t4", "occupants",
		"player", "player", "goblin", 50)["ok"]),
		"legends current occupants impossible")
	check(not bool(k.learn_legends("t4", "geometry",
		"individual_dwarf", "d1", "hall", 50)["ok"]),
		"dwarf legends impossible")
	check(not bool(k.learn_direct("t4", "geometry",
		"fortress", "fort", "hall", 100, true)["ok"]),
		"fortress direct sight impossible")
	check(not bool(k.learn_direct("t4", "geometry",
		"civilisation", "civ", "hall", 100, true)["ok"]),
		"civilisation direct sight impossible")
	check(not bool(k.enqueue_report("individual_dwarf", "d1",
		"player", "player", "t1", "geometry", 100,
		"rumour", false)["ok"]),
		"player rumour impossible")

	# Concealment never forgetting; re-reveal refreshes
	# only the observed component.
	check(not bool(k.conceal("t1", "contents",
		"individual_dwarf", "d1", "forget")["ok"]),
		"concealment as forgetting refused")
	check(bool(k.conceal("t1", "contents",
		"individual_dwarf", "d1", "stale_retention")["ok"]),
		"concealment stale retention rowed")
	check(k.record_for("t1", "contents", "individual_dwarf",
		"d1", 300)["value"] == "granite boulder",
		"concealed record retained, not erased")
	k.learn_direct("t1", "contents", "individual_dwarf",
		"d1", "gold nugget", 300, true)
	check(k.record_for("t1", "contents", "individual_dwarf",
		"d1", 300)["effective_state"] == "known",
		"re-reveal refreshes observed component")
	check(k.record_for("t1", "occupants", "individual_dwarf",
		"d1", 300)["effective_state"] == "stale_as_of",
		"re-reveal grants no other component")

	# Identical entitled knowledge, identical surfaces.
	var k2 = Owner.new()
	k2.learn_direct("t5", "contents", "individual_dwarf",
		"a", "iron ore", 100, true)
	k2.learn_direct("t5", "contents", "individual_dwarf",
		"b", "iron ore", 100, true)
	check(k2.surface("t5", "contents", "individual_dwarf",
		"a", 150, "gold", true) == k2.surface("t5",
		"contents", "individual_dwarf", "b", 150, "gold",
		true), "identical entitled knowledge identical surface")

	# Save/load roundtrip verbatim, pending withheld
	# preserved, forged saves refused.
	var saved: Dictionary = k.serialize()
	var k3 = Owner.new()
	check(bool(k3.load_from(saved)["ok"]),
		"knowledge roundtrip loads")
	check(k3.record_for("t1", "occupants", "fortress",
		"fort", 1010)["value"] == "goblin",
		"roundtrip record verbatim, not refreshed")
	var forged: Dictionary = saved.duplicate(true)
	forged["records"]["bad|contents|fortress:fort"] = {
		"tile": "bad", "component": "contents",
		"knower": "fortress", "knower_id": "fort",
		"state": "unknown", "value": "gold", "as_of": 1,
		"channel": "report",
		"correction_channel": "report"}
	check(not bool(Owner.new().load_from(forged)["ok"]),
		"forged unknown carrying value refused")
	var forged2: Dictionary = saved.duplicate(true)
	forged2["records"]["bad|contents|fortress:fort"] = {
		"tile": "bad", "component": "contents",
		"knower": "fortress", "knower_id": "fort",
		"state": "stale_as_of", "value": "gold",
		"as_of": -1, "channel": "report",
		"correction_channel": "report"}
	check(not bool(Owner.new().load_from(forged2)["ok"]),
		"forged stale without as-of refused")

	var register := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(register.count(
		"ID: VERIFY-40.15-2-12-knowledge") == 1,
		"register row exactly once")

	if fails == 0:
		print("verify_prompt_2_12_gate PASS PARTIAL ",
			"fails=0")
	else:
		print("verify_prompt_2_12_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
