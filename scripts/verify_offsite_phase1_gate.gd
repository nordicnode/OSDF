extends SceneTree
## Offsite Phase 1 gate, 12 checks, PARTIAL.
## Live (Tier A ungated record/store/save-shape only):
## origin/neighbour record exact as stored, stored counts
## by contact state as stored, 0-neighbour and fortress-
## only shapes, holdings totals from the live holdings
## store, world-to-fortress link after embark params,
## save/reload round-trip and idempotence, old-save empty
## branch (0 invented), corrupt-shape normalization,
## read-only accessor copies, missions regression.
## BLOCKED, not faked: genuine evidence O1-O5 absent at
## execution (0 of 5 discharged), so origin display (O1),
## neighbour membership/order (O2), hiding (O3, no interim
## substitute), holdings display/legend (O4), field
## schema (O5), R5 old-save/display wording and captures
## 01-08+09 are not implemented or claimed here. Renderer
## and world_history.gd are not edited in this slice.
## Missions/raids scenario stays BLOCKED explicit.

var checks: int = 0
var fails: Array = []

func check(name: String, ok: bool, detail: String = "") -> void:
	checks += 1
	if ok:
		print("PASS ", name, " ", detail)
	else:
		fails.append(name)
		print("FAIL ", name, " ", detail)

func fixture_history() -> Dictionary:
	return {"civs": [
		{"id": 7, "name": "Originhold", "type": "Mountain", "relations": {"8": "peace"}},
		{"id": 8, "name": "Neighbourford", "type": "Plains", "contact_state": "stored_a", "reachable": true, "relations": {"7": "peace"}},
		{"id": 9, "name": "Farreach", "type": "Forest", "contact_state": "stored_b", "reachable": false, "relations": {"7": "war"}},
		{"id": 10, "name": "Quietdeep", "type": "Evil"},
		{"id": 11, "name": "Secondford", "type": "Plains", "contact_state": "stored_a", "reachable": true},
	]}

func _init() -> void:
	var sim := Simulation.new(1337)
	var counts: Dictionary = sim.seed_offsite_from_history(fixture_history(), {"id": 7, "name": "Originhold", "type": "Mountain"})
	# 01 origin record exact as stored, 1 source, link state
	var origin: Dictionary = sim.offsite_origin_record()
	var link: Dictionary = sim.offsite_link_state()
	check("01-origin-record-link", origin == {"civ_id": 7, "name": "Originhold", "type": "Mountain"} and int(link["origin_civ_id"]) == 7 and bool(link["seeded"]) and int(counts["origin_present"]) == 1, "origin=7 present=1 seeded=1 display=BLOCKED-O1")
	# 02 neighbours stored count/names/fields exact
	var names: Array = []
	var fields_ok: bool = sim.offsite_neighbours.size() == 4
	for nb in sim.offsite_neighbours:
		names.append(str(nb.get("name", "")))
		for k in ["civ_id", "name", "type", "contact_state", "relations", "reachable", "reachable_known"]:
			if not nb.has(k):
				fields_ok = false
	check("02-neighbours-stored-exact", fields_ok and names == ["Neighbourford", "Farreach", "Quietdeep", "Secondford"] and str(sim.offsite_neighbours[0]["relations"]) == "peace" and str(sim.offsite_neighbours[1]["relations"]) == "war", "neighbours=4 names_exact=1 order=BLOCKED-O2")
	# 03 stored contact counts only; shown/hidden not asserted
	var by_state: Dictionary = counts["contact_by_state"]
	check("03-contact-counts-stored", int(by_state.get("stored_a", -1)) == 2 and int(by_state.get("stored_b", -1)) == 1 and int(counts["contact_absent"]) == 1 and int(counts["reachable_known"]) == 3 and int(counts["reachable_true"]) == 2, "stored_a=2 stored_b=1 absent=1 reachable=2/3 hiding=BLOCKED-O3")
	# 04 zero neighbours shape, nothing invented
	var zero := Simulation.new(1337)
	var zc: Dictionary = zero.seed_offsite_from_history({"civs": [{"id": 7, "name": "Originhold", "type": "Mountain"}]}, {"id": 7, "name": "Originhold", "type": "Mountain"})
	check("04-zero-neighbours", int(zc["neighbours_total"]) == 0 and zero.offsite_neighbours.is_empty() and int(zc["origin_present"]) == 1, "neighbours=0 invented=0 empty_state=BLOCKED-O2")
	# 05 holdings totals read live holdings store
	sim.seed_holdings_from_history({"sites": [
		{"id": 1, "name": "Capitalhold", "owner_civ": 7, "controller_civ": 7, "link": "direct", "population": 900, "capital": true, "x": 10, "y": 10},
		{"id": 2, "name": "Vassalford", "owner_civ": 7, "controller_civ": 7, "link": "vassal", "population": 300, "capital": false, "x": 12, "y": 10},
		{"id": 3, "name": "Foreignsite", "owner_civ": 9, "controller_civ": 9, "link": "direct", "population": 500, "capital": true, "x": 20, "y": 20},
	]}, 7, "Vassalford")
	var c5: Dictionary = sim.offsite_counts()
	check("05-holdings-live-store", int(c5["holdings_total"]) == 2 and int(c5["holdings_fortress_site"]) == 1 and int(c5["holdings_beyond_fortress"]) == 1 and int(c5["neighbours_total"]) == 4, "holdings=2 fortress=1 beyond=1 display=BLOCKED-O4")
	# 06 fortress-only holdings shape
	var fort := Simulation.new(1337)
	fort.seed_offsite_from_history(fixture_history(), {"id": 7, "name": "Originhold", "type": "Mountain"})
	fort.seed_holdings_from_history({"sites": [{"id": 1, "name": "Fortsite", "owner_civ": 7, "controller_civ": 7, "link": "direct", "population": 7, "capital": false, "x": 5, "y": 5}]}, 7, "Fortsite")
	var c6: Dictionary = fort.offsite_counts()
	check("06-fortress-only-holdings", int(c6["holdings_total"]) == 1 and int(c6["holdings_beyond_fortress"]) == 0, "holdings=1 beyond=0 empty_state=BLOCKED-O4")
	# 07 link after embark params without reload
	var embarked := Simulation.new(1337, {"origin_civ": {"id": 7, "name": "Originhold", "type": "Mountain"}, "world": {"history": fixture_history()}})
	var elink: Dictionary = embarked.offsite_link_state()
	check("07-link-after-embark", int(elink["origin_civ_id"]) == 7 and bool(elink["seeded"]) and int(elink["neighbours_total"]) == 4 and embarked.holdings_origin_civ_id == -1, "origin=7 seeded=1 neighbours=4 reload=0")
	# 08 save/reload field-for-field, second cycle idempotent
	var state1: String = JSON.stringify([sim.offsite_origin, sim.offsite_neighbours])
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	var sim2b := Simulation.deserialize(sim2.serialize(true))
	var json2: String = JSON.stringify(sim2.serialize(true))
	check("08-save-reload-idempotent", JSON.stringify([sim2.offsite_origin, sim2.offsite_neighbours]) == state1 and JSON.stringify([sim2b.offsite_origin, sim2b.offsite_neighbours]) == state1 and sim2.offsite_seeded and json2.count("\"offsite_origin\":") == 1 and json2.count("\"offsite_neighbours\":") == 1, "neighbours=4 growth=0 blocks=1+1")
	# 09 old save without offsite keys: empty branch, 0 invented
	var old: Dictionary = sim.serialize(true)
	old.erase("offsite_origin")
	old.erase("offsite_neighbours")
	old.erase("offsite_seeded")
	var sim3 := Simulation.deserialize(old)
	check("09-old-save-empty-branch", sim3.offsite_origin.is_empty() and sim3.offsite_neighbours.is_empty() and not sim3.offsite_seeded, "origin=0 neighbours=0 invented=0 wording=BLOCKED-O1-R5")
	# 10 corrupt shapes normalized, valid preserved
	var corrupt := Simulation.new(1337)
	corrupt.offsite_origin = {"civ_id": 7, "name": "Originhold", "type": "Mountain"}
	corrupt.offsite_neighbours = [
		{"civ_id": 8, "name": "Valid", "type": "Plains", "contact_state": "stored_a", "relations": "", "reachable": true, "reachable_known": true},
		{"civ_id": 8, "name": "Duplicate", "type": "Plains"},
		{"civ_id": 7, "name": "OriginAgain", "type": "Mountain"},
		{"civ_id": -3, "name": "Invalid", "type": "Evil"},
		{"civ_id": 9, "name": "AlsoValid", "type": "Forest"},
	]
	corrupt.normalize_offsite()
	check("10-corrupt-normalized", corrupt.offsite_neighbours.size() == 2 and str(corrupt.offsite_neighbours[0]["name"]) == "Valid" and str(corrupt.offsite_neighbours[1]["name"]) == "AlsoValid" and str(corrupt.offsite_neighbours[1]["contact_state"]) == "", "valid=2 duplicate_dropped=1 origin_dropped=1 invalid_dropped=1 schema=BLOCKED-O5")
	# 11 read-only proof: accessor copies mutate 0 stored fields
	var before: String = JSON.stringify([sim.offsite_origin, sim.offsite_neighbours, sim.offsite_counts()])
	var ocopy: Dictionary = sim.offsite_origin_record()
	ocopy["name"] = "Mutated"
	var ncopy: Array = sim.offsite_neighbour_records()
	(ncopy[0] as Dictionary)["name"] = "Mutated"
	ncopy.clear()
	var after: String = JSON.stringify([sim.offsite_origin, sim.offsite_neighbours, sim.offsite_counts()])
	check("11-read-only-accessors", before == after and str(sim.offsite_origin["name"]) == "Originhold" and sim.offsite_neighbours.size() == 4, "mutated_fields=0 neighbours=4")
	# 12 missions regression: report path unchanged, scenario BLOCKED named
	var off_before: String = JSON.stringify([sim.offsite_origin, sim.offsite_neighbours])
	var report: Dictionary = sim.resolve_mission_report(0, "Remote Scouts", "recon", "Far Peak", {"leader_name": "Offmap Scout", "outcome": "returned_victorious"})
	check("12-missions-regression", not report.is_empty() and JSON.stringify([sim.offsite_origin, sim.offsite_neighbours]) == off_before, "mission_report=1 offsite_mutated=0 scenario=BLOCKED-offsite-raids-missions")
	print("BLOCKED O1-origin-display O2-membership-order O3-hiding O4-holdings-display O5-schema R5-old-save-display captures=0/8+9 evidence=0/5")
	if fails.is_empty() and checks == 12:
		print("verify_offsite_phase1_gate PASS PARTIAL checks=12")
		quit(0)
	else:
		print("verify_offsite_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
