extends SceneTree
## Holdings Phase 1 gate, 12 checks, PARTIAL.
## Live (Tier A ungated store/save-shape only): live store
## seeded once from world_history-shaped sites for the origin
## civ, 6 interim link kinds, counts-by-kind derivation at
## shapes 0/1/3/4/8/9 and fortress-only, occupied owner/
## controller preservation, corrupt-shape normalization,
## save/reload round-trip and idempotence, old-save empty
## branch (R3 unruled, 0 invented), tribute demanded/received
## regression, display-truth counts from the store.
## BLOCKED, not faked: genuine evidence H1-H5 absent at
## execution (supplier nordicnode009@gmail.com, 0 of 5
## discharged), so genuine fields/categories (H1), counting
## rule (H2, no interim substitute), population/wealth
## gates (H3), liaison offer/trigger text and keys (H4),
## holdings map/legend display (H5), R3 old-save/display
## ruling and captures 01-08+09 are not implemented or
## claimed here. Thresholds baron 1 / count 4 / duke 9 are
## named only; no eligibility is asserted. Renderer and
## world_history are not edited in this slice.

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
	return {"sites": [
		{"id": 1, "name": "Capitalhold", "owner_civ": 7, "controller_civ": 7, "link": "direct", "population": 900, "capital": true, "x": 10, "y": 10},
		{"id": 2, "name": "Vassalford", "owner_civ": 7, "controller_civ": 7, "link": "vassal", "population": 300, "capital": false, "x": 12, "y": 10},
		{"id": 3, "name": "Occupiedtown", "owner_civ": 9, "controller_civ": 7, "link": "occupied", "population": 200, "capital": false, "x": 14, "y": 10},
		{"id": 4, "name": "Tributaryham", "owner_civ": 7, "controller_civ": 7, "link": "tributary", "population": 100, "capital": false, "x": 16, "y": 10},
		{"id": 5, "name": "Occtriburg", "owner_civ": 9, "controller_civ": 7, "link": "tributary", "population": 80, "capital": false, "x": 18, "y": 10},
		{"id": 6, "name": "Econmarket", "owner_civ": 7, "controller_civ": 7, "link": "economic", "population": 150, "capital": false, "x": 20, "y": 10},
		{"id": 7, "name": "Foreignsite", "owner_civ": 9, "controller_civ": 9, "link": "direct", "population": 500, "capital": true, "x": 30, "y": 30},
		{"id": 8, "name": "Unknownkind", "owner_civ": 7, "controller_civ": 7, "link": "mystery", "population": 10, "capital": false, "x": 22, "y": 10},
	]}

func shape_sim(n: int) -> Simulation:
	var sim := Simulation.new(1337)
	var kinds: Array = ["direct", "vassal", "occupied", "tributary", "occupied_tributary", "economic"]
	var sites: Array = []
	for i in range(n):
		var kind: String = kinds[i % kinds.size()]
		sites.append({"id": i + 1, "name": "Site%d" % (i + 1), "owner_civ": 9 if kind in ["occupied", "occupied_tributary"] else 7, "controller_civ": 7, "link": "tributary" if kind == "occupied_tributary" else kind, "population": 100 + i, "capital": i == 0, "x": i, "y": 0})
	sim.seed_holdings_from_history({"sites": sites}, 7)
	return sim

func _init() -> void:
	# 01 thresholds named only, kinds exact
	check("01-thresholds-named-kinds6", Simulation.HOLDINGS_THRESHOLDS == {"baron": 1, "count": 4, "duke": 9} and Simulation.HOLDINGS_LINK_KINDS == ["direct", "vassal", "occupied", "tributary", "occupied_tributary", "economic"], "baron=1 count=4 duke=9 kinds=6 eligibility=BLOCKED-H2")
	# 02 seeded from history, exact counts, fields present
	var sim := Simulation.new(1337)
	var counts: Dictionary = sim.seed_holdings_from_history(fixture_history(), 7, "Vassalford")
	var fields_ok: bool = sim.holdings.size() == 6
	for h in sim.holdings:
		for k in ["site_id", "site_name", "owner_civ", "controller_civ", "link_kind", "population", "capital", "fortress_site"]:
			if not h.has(k):
				fields_ok = false
	check("02-store-seeded-counts", fields_ok and int(counts["total"]) == 6 and int(counts["direct"]) == 1 and int(counts["vassal"]) == 1 and int(counts["occupied"]) == 1 and int(counts["tributary"]) == 1 and int(counts["occupied_tributary"]) == 1 and int(counts["economic"]) == 1 and int(counts["capital"]) == 1 and int(counts["fortress_site"]) == 1 and int(counts["skipped_unknown"]) == 1 and sim.holdings_origin_civ_id == 7 and sim.holdings_seeded, "total=6 each_kind=1 capital=1 fortress=1 skipped_unknown=1 foreign_excluded=1")
	# 03 shapes 0/1/3/4/8/9 counts derivation (not eligibility)
	var shapes_ok: bool = true
	var shape_detail: Array = []
	for n in [0, 1, 3, 4, 8, 9]:
		var s2 := shape_sim(n)
		var c2: Dictionary = s2.holdings_counts_by_kind()
		shape_detail.append("%d:%d" % [n, int(c2["total"])])
		if int(c2["total"]) != n or s2.holdings.size() != n:
			shapes_ok = false
	check("03-shapes-0-1-3-4-8-9", shapes_ok, "shapes=%s eligibility=BLOCKED-H2-H3" % ",".join(shape_detail))
	# 04 fortress-only shape
	var fort := Simulation.new(1337)
	var fc: Dictionary = fort.seed_holdings_from_history({"sites": [{"id": 1, "name": "Fortsite", "owner_civ": 7, "controller_civ": 7, "link": "direct", "population": 7, "capital": false, "x": 5, "y": 5}]}, 7, "Fortsite")
	check("04-fortress-only", int(fc["total"]) == 1 and int(fc["fortress_site"]) == 1 and int(fc["capital"]) == 0, "total=1 fortress=1 capital=0 fortress_counts=BLOCKED-H2")
	# 05 occupied owner/controller preserved, counted once
	var occ: Dictionary = sim.get_holding(3)
	check("05-occupied-preserved-once", int(occ.get("owner_civ", -1)) == 9 and int(occ.get("controller_civ", -1)) == 7 and int(sim.holdings_counts_by_kind()["occupied"]) == 1, "owner=9 controller=7 occupied=1 inclusion=BLOCKED-H2")
	# 06 tributary / occupied tributary / economic per kind
	var c6: Dictionary = sim.holdings_counts_by_kind()
	check("06-trib-occtrib-economic", int(c6["tributary"]) == 1 and int(c6["occupied_tributary"]) == 1 and int(c6["economic"]) == 1, "tributary=1 occupied_tributary=1 economic=1 inclusion=BLOCKED-H2")
	# 07 corrupt shapes normalized, valid preserved
	var corrupt := Simulation.new(1337)
	corrupt.holdings = [
		{"site_id": 1, "site_name": "Valid", "owner_civ": 7, "controller_civ": 7, "link_kind": "direct", "population": 10, "capital": true, "fortress_site": false},
		{"site_id": 1, "site_name": "Duplicate", "owner_civ": 7, "controller_civ": 7, "link_kind": "vassal", "population": 10, "capital": false, "fortress_site": false},
		{"site_id": 2, "site_name": "Unknown", "owner_civ": 7, "controller_civ": 7, "link_kind": "mystery", "population": 10, "capital": false, "fortress_site": false},
		{"site_id": 3, "site_name": "NoOwner", "link_kind": "direct", "population": 10, "capital": false, "fortress_site": false},
		{"site_id": 4, "site_name": "NoController", "owner_civ": 7, "link_kind": "vassal", "population": -5, "capital": false, "fortress_site": false},
	]
	corrupt.normalize_holdings()
	check("07-corrupt-normalized", corrupt.holdings.size() == 2 and str(corrupt.holdings[0]["site_name"]) == "Valid" and int(corrupt.holdings[1]["controller_civ"]) == 7 and int(corrupt.holdings[1]["population"]) == 0, "valid=2 duplicate_dropped=1 unknown_dropped=1 missing_owner_dropped=1 schema=BLOCKED-H1")
	# 08 save/reload field-for-field
	var state1: String = JSON.stringify(sim.holdings)
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	check("08-save-reload", JSON.stringify(sim2.holdings) == state1 and sim2.holdings_origin_civ_id == 7 and sim2.holdings_seeded and sim2.holdings_counts_by_kind() == sim.holdings_counts_by_kind(), "holdings=%d origin=7 state_equal=1" % sim2.holdings.size())
	# 09 second cycle idempotent, holdings block exactly once
	var sim2b := Simulation.deserialize(sim2.serialize(true))
	var json2: String = JSON.stringify(sim2.serialize(true))
	check("09-second-cycle-idempotent", JSON.stringify(sim2b.holdings) == state1 and sim2b.holdings.size() == 6 and json2.count("\"holdings\":") == 1, "holdings=6 growth=0 block_count=1")
	# 10 old save without holdings keys: empty branch, 0 invented
	var old: Dictionary = sim.serialize(true)
	old.erase("holdings")
	old.erase("holdings_origin_civ_id")
	old.erase("holdings_seeded")
	var sim3 := Simulation.deserialize(old)
	check("10-old-save-empty-branch", sim3.holdings.is_empty() and sim3.holdings_origin_civ_id == -1 and not sim3.holdings_seeded, "holdings=0 invented=0 branch=empty R3=BLOCKED-unruled")
	# 11 tribute regression: refused transfers 0, received exact, demanded separated
	var items_before: int = sim.items.size()
	var creatures_before: int = sim.creatures.size()
	var paid: Dictionary = sim.resolve_tribute_report(0, "Tributaryham", "Origin Civ", [{"name": "bars", "material": "silver", "kind": "bar", "qty": 2}], {"creatures": [{"species": "deer", "name": "Tribute Stag"}], "demanded_items": [{"name": "bars", "material": "silver", "kind": "bar", "qty": 5}], "total_value": 400, "outcome": "tribute_partial"})
	var items_paid: int = sim.items.size() - items_before
	var creatures_paid: int = sim.creatures.size() - creatures_before
	var refused: Dictionary = sim.resolve_tribute_report(0, "Tributaryham", "Origin Civ", [{"name": "bars", "material": "gold", "kind": "bar", "qty": 3}], {"creatures": [{"species": "deer", "name": "Refused Stag"}], "demanded_items": [{"name": "bars", "material": "gold", "kind": "bar", "qty": 3}], "outcome": "tribute_refused"})
	check("11-tribute-regression", items_paid == 2 and creatures_paid == 1 and (paid.get("transferred_item_ids", []) as Array).size() == 2 and (refused.get("transferred_item_ids", [1]) as Array).is_empty() and (refused.get("transferred_creature_ids", [1]) as Array).is_empty() and sim.items.size() == items_before + 2 and sim.creatures.size() == creatures_before + 1, "received_items=2 received_creatures=1 refused_items=0 refused_creatures=0 demanded_separated=1")
	# 12 display-truth counts equal store counts, no screen claimed
	var disp: Dictionary = sim.holdings_display_counts()
	var store_counts: Dictionary = sim.holdings_counts_by_kind()
	var disp_ok: bool = int(disp["origin_civ_id"]) == 7 and bool(disp["seeded"])
	for k in ["direct", "vassal", "occupied", "tributary", "occupied_tributary", "economic", "total", "capital", "fortress_site"]:
		if int(disp[k]) != int(store_counts[k]):
			disp_ok = false
	check("12-display-truth-counts", disp_ok, "total=6 display_equals_store=1 map_legend=BLOCKED-H5")
	print("BLOCKED H1-fields H2-counting H3-population-wealth H4-offer-trigger H5-map-legend R3-old-save-display captures=0/8+9 evidence=0/5")
	if fails.is_empty() and checks == 12:
		print("verify_holdings_phase1_gate PASS PARTIAL checks=12")
		quit(0)
	else:
		print("verify_holdings_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
