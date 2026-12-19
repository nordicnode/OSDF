extends SceneTree
## Prompt 2.33 gate: tile custody forms.
## Self-test plus staged in-memory owned/
## possessed/carried/stored/claimed/contested/
## seized/abandoned/unheld/no-custody legs,
## PARTIAL naming
## VERIFY-61-01-F16-2-33-custody and
## Prompt 70.56. No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_custody_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func subj(bearer: String,
		container: String = "") -> Dictionary:
	return {"bearer": bearer,
		"coordinates": "12,40,13",
		"terrain_feature": "granite wall",
		"designation": "dig",
		"occupant": "", "contents": "",
		"site": "fortress",
		"container_id": container}
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 540, "540 census rows")
	check(int(v["impossible"]) == 42,
		"42 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# Owned tile, contents stored separately.
	var d = Owner.define(s, "tile1",
		"terrain_tile", subj("tile:12,40,13"),
		"fortress", "owned", "assignment", 0)
	check(d["ok"] and d["outcome"] == "owned",
		"owned terrain tile")
	Owner.define(s, "gem1", "tile_contents",
		subj("gem:1", "tile1"), "fortress",
		"stored", "production", 0)
	# Two holders contrary to rows refused.
	check(not Owner.define(s, "tile1b",
		"terrain_tile", subj("tile:12,40,13"),
		"invader", "owned", "capture", 1)["ok"],
		"one tile held by two occupants refused")
	check(not Owner.acquire(s, "tile1",
		"invader", "owned", "capture", 1)["ok"],
		"held tile silently reassigned refused")
	# Transfer: interrupted leaves unchanged,
	# then handover with contents kept separate.
	check(not Owner.transfer(s, "tile1",
		"fortress", "unknown", "owned",
		"handover", true, 2)["ok"]
		and s["records"]["tile1"]["holder"]
			== "fortress",
		"interrupted transfer custody unchanged")
	check(not Owner.transfer(s, "tile1",
		"invader", "office", "owned",
		"handover", true, 2)["ok"],
		"transfer by non-holder refused")
	var tr = Owner.transfer(s, "tile1",
		"fortress", "office", "owned",
		"digging", false, 3)
	check(tr["ok"] and tr["contents_kept"].size()
		== 1
		and s["records"]["gem1"]["holder"]
			== "fortress",
		"contents not silently moved with tile")
	var tr2 = Owner.transfer(s, "tile1",
		"office", "fortress", "owned",
		"building", true, 4)
	check(tr2["ok"]
		and tr2["contents_moved"].size() == 1
		and s["records"]["gem1"]["holder"]
			== "fortress",
		"contents move only where rowed")
	# Contested: interim holder stands, rowed
	# order decides, loser recorded.
	var ct = Owner.contest(s, "tile1",
		"claimant_b", 1, 2, 5)
	check(ct["ok"] and ct["outcome"]
		== "contested"
		and ct["interim_holder"] == "fortress",
		"contested interim holder stands")
	check(not Owner.transfer(s, "tile1",
		"fortress", "office", "owned",
		"handover", true, 5)["ok"],
		"contested transfer refused")
	var rs = Owner.resolve_contest(s, "tile1",
		"player", 6)
	check(rs["ok"] and rs["winner"]
		== "claimant_b"
		and rs["losers"].size() == 1
		and s["records"]["tile1"]["state"]
			== "claimed",
		"contest resolved by rowed order, "
		+ "claimed not settled")
	# Seizure involuntary, reclaim by prior
	# holder on surviving claim.
	var sz = Owner.seize(s, "tile1",
		"invader", false, 7)
	check(sz["ok"] and sz["outcome"] == "seized"
		and s["records"]["tile1"]["prior_holder"]
			== "claimant_b",
		"seized distinct voluntary/abandoned")
	check(not Owner.reclaim(s, "tile1",
		"fortress", "tile:12,40,13", "", 8)["ok"]
		and s["records"]["tile1"]["holder"]
			== "invader",
		"reclaim with no rowed claim refused, "
		+ "custody unchanged")
	check(not Owner.reclaim(s, "tile1",
		"claimant_b", "tile:rebuilt", "", 8)["ok"],
		"stale claim on rebuilt bearer refused")
	var rc = Owner.reclaim(s, "tile1",
		"claimant_b", "tile:12,40,13", "", 9)
	check(rc["ok"] and rc["outcome"] == "claimed"
		and s["records"]["tile1"]["holder"]
			== "claimant_b",
		"reclaim after seizure restores prior")
	# Abandonment distinct unheld/no-custody;
	# reclaim only on surviving claim.
	Owner.define(s, "wall1", "floor_or_wall",
		subj("wall:1"), "mason", "possessed",
		"production", 0)
	check(Owner.abandon(s, "wall1", "mason",
		false, 10)["outcome"] == "abandoned",
		"abandoned by holder")
	check(not Owner.reclaim(s, "wall1",
		"mason", "wall:1", "", 11)["ok"],
		"abandoned without surviving claim "
		+ "reclaim refused")
	check(not Owner.acquire(s, "wall1",
		"mason", "owned", "finding", 11)["ok"],
		"abandoned acquired as unheld refused")
	# Unheld acquire carried/worn; holder death
	# leaves surviving claim for successor.
	Owner.define(s, "tool1", "tile_contents",
		subj("tool:1"), "", "unheld", "none", 0)
	var aq = Owner.acquire(s, "tool1", "miner",
		"worn", "finding", 12)
	check(aq["ok"] and aq["outcome"] == "carried"
		and s["records"]["tool1"]["kind"]
			== "worn",
		"unheld acquired worn/carried, not owned")
	var ld = Owner.lose(s, "tool1",
		"simulation", "holder_death",
		"heir", 13)
	check(ld["ok"] and ld["outcome"] == "unheld",
		"holder death leaves unheld")
	check(Owner.reclaim(s, "tool1", "heir",
		"tool:1", "", 14)["ok"],
		"successor reclaims on surviving claim")
	# Destruction: contents freed, never vanish;
	# substitute reclaim for destroyed subject.
	Owner.define(s, "room1", "occupied_tile",
		subj("room:1"), "fortress", "owned",
		"assignment", 0)
	Owner.define(s, "bed1", "tile_contents",
		subj("bed:1", "room1"), "fortress",
		"stored", "production", 0)
	var ds = Owner.lose(s, "room1",
		"simulation", "destruction", "", 15)
	check(ds["ok"]
		and ds["contents_freed"].size() == 1
		and s["records"]["bed1"]["state"]
			== "unheld",
		"contents freed on terrain destruction, "
		+ "never vanishing")
	# No-custody explicit, distinct unheld.
	Owner.define(s, "sky1",
		"revealed_or_hidden_tile", subj("sky:1"),
		"", "no_custody", "none", 0)
	check(not Owner.acquire(s, "sky1",
		"fortress", "owned", "assignment",
		16)["ok"],
		"no-custody acquired refused")
	check(not Owner.define(s, "bad1",
		"designated_tile", subj("des:1"),
		"unknown", "claimed", "assignment",
		0)["ok"],
		"unknown holder refused")
	check(not Owner.define(s, "bad2",
		"nowhere", subj("x:1"), "fortress",
		"owned", "assignment", 0)["ok"],
		"unrowed surface refused")
	# Hazard claims refused by name.
	for claim in ["two_holders",
			"contents_vanish_on_terrain_change",
			"stale_designation_rebuilt_tile",
			"transfer_drops_subject",
			"transfer_duplicates_contents",
			"transfer_silent_reassign",
			"loss_no_consequence",
			"seizure_excess_consequence",
			"contest_unfavoured_claimant",
			"contest_never_resolved",
			"reclaim_no_rowed_claim",
			"reclaim_refused_where_rowed",
			"possessed_as_owned",
			"claimed_as_settled",
			"contested_as_resolved",
			"seized_as_voluntary",
			"abandoned_unheld_no_custody_collapsed"]:
		check(not Owner.hazard_claim(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim; forged saves refused.
	var exported: Dictionary = \
		Owner.export_state(s)
	var imported: Dictionary = \
		Owner.import_state(exported)
	check(imported["ok"]
		and imported["state"]["records"].size()
			== s["records"].size(),
		"roundtrip verbatim")
	var forged1: Dictionary = \
		exported.duplicate(true)
	forged1["records"]["tile1"]["holder"] = ""
	check(not Owner.import_state(forged1)["ok"],
		"forged held-with-no-holder refused")
	var forged2: Dictionary = \
		exported.duplicate(true)
	forged2["records"]["sky1"]["holder"] = \
		"fortress"
	check(not Owner.import_state(forged2)["ok"],
		"forged no-custody holder refused")
	var forged3: Dictionary = \
		exported.duplicate(true)
	forged3["records"]["gem1"]["subject"][
		"container_id"] = "vanished"
	check(not Owner.import_state(forged3)["ok"],
		"forged vanished container refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"VERIFY-61-01-F16-2-33-custody"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_33_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_33_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
