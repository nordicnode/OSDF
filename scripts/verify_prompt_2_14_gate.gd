extends SceneTree

## Prompt 2.14 gate: tile-change causal attribution,
## support removal, designation, fluid, weight and
## collapse kill credit. Self-test plus staged
## in-memory collapse legs, PARTIAL naming
## VERIFY-42.16-2-14-causality and Prompt 70.37.
## No fixture files written, no player save,
## gamelog, legends or records touched.

const Owner := preload(
	"res://scripts/tile_change_causality.gd")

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
	check(int(v["rows"]) == 108, "108 census rows")
	check(int(v["impossible"]) == 88, "88 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field), "tuple field %s %s" % [
				field, String(row["id"])])
		check(String(row["verify_id"]) == Owner.VERIFY_ROW,
			"verify id " + String(row["id"]))
	# Census diffed against shipped host tokens.
	var host_src := FileAccess.get_file_as_string(
		"res://scripts/tile_state_transition.gd")
	for token in Owner.TRANSITIONS:
		check(host_src.contains("\"" + token + "\""),
			"host transition token " + token)
	check(not Owner.credit_beyond_cutoff(),
		"no credit beyond cutoff")
	check(not Owner.support_blame_vanishes(),
		"support blame never vanishes")
	check(not Owner.nearest_dwarf_blamed(),
		"nearest dwarf never blamed")

	var t = Owner.new()
	# Mining collapse death inside cutoff: falling
	# tile direct, miner and designator indirect.
	var r1: Dictionary = t.attribute({
		"id": "c1", "transition": "collapse",
		"trigger": "support_removal", "outcome": "death",
		"tick": 100, "direct_cause": "falling granite",
		"chain": [
			{"agent": "miner", "hops": 1,
				"role": "support_remover"},
			{"agent": "designator", "hops": 2,
				"role": "designator"}]})
	check(bool(r1["ok"]), "mining collapse attributed")
	check(r1["record"]["cause_state"] == "attributed",
		"cause attributed")
	var split_total := 0
	for agent in r1["record"]["split"]:
		split_total += int(r1["record"]["split"][agent])
	check(split_total == 100, "multi-cause split sums 100")

	# Beyond cutoff: chain stops, death is explicit
	# no-cause, claimed nearest dwarf refused.
	var r2: Dictionary = t.attribute({
		"id": "c2", "transition": "collapse",
		"trigger": "decay", "outcome": "death",
		"tick": 100, "direct_cause": "falling granite",
		"chain": [{"agent": "old_miner", "hops": 9,
			"role": "support_remover"}]})
	check(bool(r2["ok"])
		and r2["record"]["cause_state"] \
			== "explicit_no_cause"
		and r2["record"]["recipients"].is_empty()
		and r2["record"]["beyond_cutoff"].size() == 1,
		"beyond cutoff explicit no-cause")
	var r2b: Dictionary = t.attribute({
		"id": "c2b", "transition": "collapse",
		"trigger": "decay", "outcome": "death",
		"tick": 100, "direct_cause": "falling granite",
		"chain": [{"agent": "old_miner", "hops": 9,
			"role": "support_remover"}],
		"claimed_recipient": "nearest_dwarf"})
	check(not bool(r2b["ok"]),
		"nearest dwarf claim refused")

	# Fluid delivers final trigger; support-removal
	# blame inside cutoff does not vanish.
	var r3: Dictionary = t.attribute({
		"id": "c3", "transition": "collapse",
		"trigger": "fluid_pressure",
		"outcome": "destruction", "tick": 200,
		"direct_cause": "flood water",
		"owner": "fortress",
		"chain": [{"agent": "miner", "hops": 2,
			"role": "support_remover"}]})
	check(bool(r3["ok"])
		and r3["record"]["recipients"].size() == 1
		and r3["record"]["destroyer"] == "miner"
		and r3["record"]["owner"] == "fortress",
		"fluid final trigger keeps support blame, "
			+ "owner distinct from destroyer")

	# Intervening creature weight shares with the
	# upstream support-remover inside cutoff.
	var r4: Dictionary = t.attribute({
		"id": "c4", "transition": "collapse",
		"trigger": "creature_weight", "outcome": "death",
		"tick": 300, "direct_cause": "falling granite",
		"chain": [
			{"agent": "yak", "hops": 1,
				"role": "intervening"},
			{"agent": "miner", "hops": 2,
				"role": "support_remover"}]})
	check(bool(r4["ok"])
		and r4["record"]["split"].size() == 2,
		"creature weight shares chain")

	# Designation with no executor: ordering cause
	# only, no death credit; collapse by designation
	# alone is an impossible row.
	var r5: Dictionary = t.attribute({
		"id": "c5", "transition": "dig",
		"trigger": "designation", "outcome": "no_harm",
		"tick": 300, "direct_cause": "designation",
		"chain": [{"agent": "designator", "hops": 1,
			"role": "designator"}]})
	check(bool(r5["ok"])
		and bool(r5["record"]["ordering_cause_only"])
		and r5["record"]["split"].is_empty(),
		"designation ordering cause only")
	check(not bool(t.attribute({
		"id": "c5b", "transition": "collapse",
		"trigger": "designation", "outcome": "death",
		"tick": 300, "direct_cause": "designation",
		"chain": []})["ok"]),
		"collapse by designation alone impossible")
	check(not bool(t.attribute({
		"id": "c5c", "transition": "smooth",
		"trigger": "designation", "outcome": "death",
		"tick": 300, "direct_cause": "smoothing",
		"chain": []})["ok"]),
		"death through smoothing impossible")
	check(not bool(t.attribute({
		"id": "c5d", "transition": "collapse",
		"trigger": "decay", "outcome": "death"})["ok"]),
		"missing data refused, not no-cause")

	# Same record for every consumer; liability
	# decays after a year, record persists.
	var view_a: Dictionary = t.consumer_view("c1",
		"announcements", 100)
	var view_j: Dictionary = t.consumer_view("c1",
		"justice", 100)
	var view_l: Dictionary = t.consumer_view("c1",
		"legends", 100)
	check(view_a["recipients"] == view_j["recipients"]
		and view_j["recipients"] == view_l["recipients"]
		and view_a["split"] == view_l["split"],
		"identical attribution every consumer")
	check(t.consumer_view("c1", "justice",
		100 + Owner.LIABILITY_DECAY_TICKS)["liability"] \
			.is_empty()
		and not t.record("c1").is_empty(),
		"liability decays, record persists")
	check(not bool(t.consumer_view("c1", "rumour",
		100)["ok"]), "unrowed consumer refused")

	# Correction by supersession, original retained.
	var r6: Dictionary = t.attribute({
		"id": "c6", "transition": "collapse",
		"trigger": "support_removal", "outcome": "death",
		"tick": 400, "direct_cause": "falling granite",
		"supersedes": "c1",
		"chain": [{"agent": "miner", "hops": 1,
			"role": "support_remover"}]})
	check(bool(r6["ok"])
		and t.record("c1")["superseded_by"] == "c6"
		and t.record("c1")["recipients"].size() == 2,
		"supersession retains original")

	# Save/load verbatim; forged rows refused.
	var saved: Dictionary = t.save_to()
	var t2 = Owner.new()
	check(bool(t2.load_from(saved)["ok"]),
		"attribution roundtrip loads")
	check(t2.record("c2")["cause_state"] \
			== "explicit_no_cause",
		"no-cause marking survives load")
	var forged: Dictionary = saved.duplicate(true)
	forged["records"]["bad"] = {
		"id": "bad", "cause_state": "attributed",
		"recipients": [{"agent": "far", "hops": 9,
			"role": "support_remover"}],
		"split": {"far": 100}}
	check(not bool(Owner.new().load_from(forged)["ok"]),
		"forged credit beyond cutoff refused")
	var forged2: Dictionary = saved.duplicate(true)
	forged2["records"]["bad2"] = {
		"id": "bad2", "cause_state": "explicit_no_cause",
		"recipients": [{"agent": "x", "hops": 1,
			"role": "support_remover"}], "split": {}}
	check(not bool(Owner.new().load_from(forged2)["ok"]),
		"forged no-cause carrying recipients refused")
	var forged3: Dictionary = saved.duplicate(true)
	forged3["records"]["bad3"] = {
		"id": "bad3", "cause_state": "missing",
		"recipients": [], "split": {}}
	check(not bool(Owner.new().load_from(forged3)["ok"]),
		"forged cause marking refused")

	var register := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(register.count(
		"ID: VERIFY-42.16-2-14-causality") == 1,
		"register row exactly once")

	if fails == 0:
		print("verify_prompt_2_14_gate PASS PARTIAL ",
			"fails=0")
	else:
		print("verify_prompt_2_14_gate FAIL fails=", fails)
	quit(1 if fails > 0 else 0)
