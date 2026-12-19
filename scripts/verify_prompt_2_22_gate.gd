extends SceneTree
## Prompt 2.22 gate: tile selection forms. Self-test
## plus staged in-memory empty/single/clear-winner/
## exact-tie/ineligible-top/excluded/invalidation legs,
## PARTIAL naming VERIFY-50.16-2-22-selection and
## Prompt 70.45. No fixture files, no player save.
const Owner := preload("res://scripts/tile_selection_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func cand(id, x, y, z, d, c, flags = {}):
	var r = Owner.make_candidate(id, x, y, z, d, c, flags)
	check(r["ok"], "candidate " + id)
	return r["candidate"]
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates " + str(v["errors"]))
	print("census rows=", v["rows"], " impossible=", v["impossible"])
	check(int(v["rows"]) == 252, "252 census rows")
	check(int(v["impossible"]) == 9, "9 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field), "tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string("res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"), "host revealed token")
	check(not Owner.make_candidate("", 0,0,0,1,1)["ok"]
		and not Owner.make_candidate("t",0,0,0,-1,1)["ok"]
		and not Owner.make_candidate("t",0,0,0,1,1,
			{"exclusion":"invented"})["ok"],
		"unrowed candidate refused")
	check(not Owner.select("invented", [])["ok"],
		"unrowed surface refused")
	# Empty pool: explicit, never invented placement.
	var empty = Owner.select("construction", [])
	check(empty["outcome"] == "empty_pool"
		and empty["selected"] == "", "empty pool explicit")
	var all_bad = Owner.select("construction",
		[cand("a",0,0,0,1,1,{"reachable":false}),
		 cand("b",1,0,0,1,1,{"occupied":true}),
		 cand("c",2,0,0,1,1,{"supported":false}),
		 cand("d",3,0,0,1,1,{"known":false})])
	check(all_bad["outcome"] == "empty_pool"
		and all_bad["rejected"].size() == 4,
		"unreachable/occupied/unsupported/unknown all rejected")
	# Single and clear winner by distance then cost,
	# never scan-order accident.
	var single = Owner.select("digging", [cand("only",5,5,0,9,9)])
	check(single["outcome"] == "single"
		and single["selected"] == "only", "single candidate")
	var clear = Owner.select("construction",
		[cand("scan-first-far",0,0,0,10,1),
		 cand("near",9,9,0,2,5),
		 cand("near-dearer",8,8,0,2,7)])
	check(clear["outcome"] == "clear_winner"
		and clear["selected"] == "near",
		"clear winner distance then cost, not scan order")
	# Exact tie broken by scan order z,y,x then id.
	var tie = Owner.select("construction",
		[cand("b-tile",3,2,0,4,4), cand("a-tile",1,2,0,4,4),
		 cand("c-tile",1,1,0,4,4)])
	check(tie["outcome"] == "exact_tie" and tie["tied"]
		and tie["selected"] == "c-tile",
		"exact tie scan-order break, tied not clear-winner")
	# Ineligible top-ranked passed over, never silently taken.
	var passed = Owner.select("construction",
		[cand("top-unreachable",0,0,0,1,1,{"reachable":false}),
		 cand("next",5,5,0,3,3)])
	check(passed["outcome"] == "ineligible_top_ranked"
		and passed["selected"] == "next"
		and passed["passed_over_top"],
		"ineligible top-ranked passed over")
	# Excluded/reserved: rival cannot take, owner can,
	# release on cancel, permanent never releases.
	var reserved = cand("res",0,0,0,1,1,
		{"exclusion":"claimed","claimed_by":"job-2"})
	var rival = Owner.select("construction",
		[reserved, cand("free",5,5,0,3,3)], "job-1")
	check(rival["selected"] == "free",
		"reserved tile not taken by rival job")
	check(not Owner.claim(reserved, "job-1")["ok"],
		"rival claim refused")
	var mine = Owner.claim(cand("m",0,0,0,1,1), "job-1")
	check(mine["ok"] and mine["candidate"]["exclusion"] == "claimed",
		"claim reserves")
	var released = Owner.release(mine["candidate"], "cancel")
	check(released["ok"]
		and released["candidate"]["exclusion"] == "none",
		"release on cancellation")
	check(not Owner.release(cand("p",0,0,0,1,1,
		{"exclusion":"permanent"}), "cancel")["ok"],
		"permanent exclusion never releases")
	check(not Owner.release(mine["candidate"], "invented")["ok"],
		"unrowed release refused")
	# Digging snapshot filters: undiggable excluded.
	var dig = Owner.select("digging",
		[cand("rock",0,0,0,1,1,{"material_diggable":false}),
		 cand("soil",4,4,0,2,2)])
	check(dig["selected"] == "soil", "digging material filter")
	# Deconstruction needs constructed.
	var dec = Owner.select("deconstruction",
		[cand("natural",0,0,0,1,1),
		 cand("built",4,4,0,2,2,{"constructed":true})])
	check(dec["selected"] == "built", "deconstruction constructed only")
	# Collapse: unsupported only, highest first.
	var col = Owner.select("collapse",
		[cand("supported",0,0,5,1,1,{"unsupported":false}),
		 cand("low",0,0,1,1,1,{"unsupported":true}),
		 cand("high",0,0,3,1,1,{"unsupported":true})])
	check(col["selected"] == "high", "collapse unsupported highest")
	# Fluid: open and below source, re-selected live.
	var flu = Owner.select("fluid_occupation",
		[cand("closed",0,0,0,1,1,{"open":false}),
		 cand("level",1,0,0,1,1,{"level_below_source":false}),
		 cand("down",2,1,0,1,1)])
	check(flu["selected"] == "down", "fluid openness/level filters")
	# Contents eligibility.
	var con = Owner.select("tile_contents",
		[cand("bad-contents",0,0,0,1,1,
			{"contents_eligible":false}),
		 cand("good",4,4,0,2,2)])
	check(con["selected"] == "good", "contents eligibility")
	# Sticky kept while eligible; invalidation re-selects;
	# churn bound enforced; live surface never sticky.
	var prev = {"selected":"near","surface":"construction"}
	var kept = Owner.reselect("construction", prev,
		[cand("near",9,9,0,2,5), cand("nearer",1,1,0,1,1)])
	check(kept["outcome"] == "sticky_kept"
		and kept["selected"] == "near",
		"sticky kept, no churn re-selection")
	var invalidated = Owner.reselect("construction", prev,
		[cand("near",9,9,0,2,5,{"occupied":true}),
		 cand("other",1,1,0,3,3)])
	check(invalidated["selected"] == "other"
		and invalidated["reselected"]
		and invalidated["invalidated"] == "near",
		"map-change invalidation re-selects")
	check(not Owner.reselect("construction", prev,
		[cand("near",9,9,0,2,5,{"occupied":true})],
		"job-1", 1)["ok"], "churn bound one per tick")
	var live = Owner.reselect("fluid_occupation",
		{"selected":"down"}, [cand("down",2,1,0,1,1),
			cand("down2",1,0,0,1,1)])
	check(live["selected"] == "down2",
		"fluid live re-selection, never sticky")
	# Roundtrip verbatim; forged saves refused.
	var pool = [cand("near",9,9,0,2,5),
		cand("unk",0,0,0,1,1,{"known":false}),
		cand("occ",1,1,0,1,1,{"occupied":true})]
	var saved = Owner.serialize(clear)
	var back = Owner.deserialize(saved, pool)
	check(back["ok"] and back["record"]["selected"] == "near",
		"roundtrip verbatim")
	var forged = saved.duplicate()
	forged["selected"] = "unk"
	check(not Owner.deserialize(forged, pool)["ok"],
		"unknown selected forged refused")
	forged = saved.duplicate()
	forged["selected"] = "occ"
	check(not Owner.deserialize(forged, pool)["ok"],
		"ineligible selected forged refused")
	forged = saved.duplicate()
	forged["selected"] = "outside"
	check(not Owner.deserialize(forged, pool)["ok"],
		"selected outside pool forged refused")
	forged = saved.duplicate()
	forged["outcome"] = "empty_pool"
	check(not Owner.deserialize(forged, pool)["ok"],
		"empty pool carrying selection forged refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.count("VERIFY-50.16-2-22-selection") >= 1,
		"register row present")
	if fails == 0:
		print("PASS PARTIAL verify_prompt_2_22_gate")
	else:
		print("FAIL verify_prompt_2_22_gate fails=", fails)
	quit(1 if fails > 0 else 0)
