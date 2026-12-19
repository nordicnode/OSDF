extends SceneTree
## Prompt 2.25 gate: tile obligation forms. Self-test
## plus staged in-memory fulfilled/pending/overdue/
## breached/excused/discharged/transferred/
## no-obligation legs, PARTIAL naming
## VERIFY-53.16-2-25-obligation and Prompt 70.48.
## No fixture files, no player save.
const Owner := preload(
	"res://scripts/tile_obligation_forms.gd")
var fails := 0
func check(cond: bool, label: String) -> void:
	if not cond:
		fails += 1
		print("FAIL ", label)
func _init() -> void:
	var v: Dictionary = Owner.validate_census()
	check(bool(v["ok"]), "census validates "
		+ str(v["errors"]))
	print("census rows=", v["rows"],
		" impossible=", v["impossible"])
	check(int(v["rows"]) == 352, "352 census rows")
	check(int(v["impossible"]) == 11,
		"11 impossible rows")
	for row in Owner.census()["rows"]:
		for field in Owner.REQUIRED_FIELDS:
			check(row.has(field),
				"tuple %s %s" % [field, row["id"]])
	var world := FileAccess.get_file_as_string(
		"res://scripts/sim_world.gd")
	check(world.contains("FLAG_REVEALED"),
		"host revealed token")
	var s = Owner.new_state()
	# Availability only: no binding duty invented.
	var av = Owner.create(s, "a1", "t1",
		"availability", "", "", "", -1, -1, 0)
	check(av["ok"] and av["outcome"] == "no_obligation"
		and not av["binding"]
		and not s["duties"].has("a1"),
		"designation availability no duty")
	check(not Owner.perform(s, "a1", false, 1)["ok"]
		and not Owner.excuse(s, "a1",
			"unreachable", 1)["ok"],
		"no-obligation not fulfilled or excused")
	check(not Owner.create(s, "x1", "t1", "invented",
		"digger1", "player", "dig", 100, 200, 0)["ok"]
		and not Owner.create(s, "x2", "t1", "office",
			"unknown", "player", "dig", 100, 200,
			0)["ok"]
		and not Owner.create(s, "x3", "t1", "office",
			"digger1", "player", "", 100, 200,
			0)["ok"],
		"unrowed source/unknown/no standard refused")
	# Pending, partial, fulfilled distinct discharged.
	check(Owner.create(s, "d1", "t1", "office",
		"digger1", "player", "dig tile", 100, 200,
		0)["outcome"] == "pending", "duty pending")
	check(Owner.advance(s, "d1", 100)["outcome"]
		== "pending", "at deadline still pending")
	check(Owner.perform(s, "d1", true, 110)["outcome"]
		== "pending"
		and s["duties"]["d1"]["progress"] == "partial",
		"partial construction pending")
	check(Owner.advance(s, "d1", 101)["outcome"]
		== "overdue", "past deadline overdue")
	check(Owner.perform(s, "d1", false, 150)["outcome"]
		== "fulfilled", "performed fulfilled")
	check(s["duties"]["d1"]["state"] == "fulfilled"
		and s["duties"]["d1"]["discharged_by"] == "",
		"fulfilled not discharged")
	check(not Owner.discharge(s, "d1", "digger1",
		151)["ok"], "discharge only by obligee")
	var dis = Owner.discharge(s, "d1", "player", 152)
	check(dis["ok"] and dis["was_fulfilled"],
		"obligee discharge after fulfilment")
	# Excuse: unreachable/flooded/forbidden/occupied
	# suspend, never breach or silent discharge.
	check(Owner.create(s, "d2", "t2", "mandate",
		"builder1", "office", "build wall", 100, 200,
		0)["ok"], "mandate duty")
	check(Owner.excuse(s, "d2", "flooded", 50)["outcome"]
		== "excused", "flooded excused")
	check(Owner.advance(s, "d2", 999)["outcome"]
		== "excused"
		and s["duties"]["d2"]["sanction"] == ""
		and s["duties"]["d2"]["state"] == "excused",
		"flooded never breach or discharged")
	check(Owner.resume(s, "d2", 120)["outcome"]
		== "overdue", "resume past deadline overdue")
	check(Owner.excuse(s, "d2", "unreachable",
		130)["ok"], "unreachable excused")
	check(Owner.resume(s, "d2", 140)["ok"]
		and Owner.excuse(s, "d2", "forbidden",
			141)["ok"]
		and Owner.resume(s, "d2", 142)["ok"]
		and Owner.excuse(s, "d2", "occupied",
			143)["ok"], "forbidden/occupied excuse")
	check(not Owner.excuse(s, "d2", "lazy", 144)["ok"],
		"unrowed excuse refused")
	# Breach only unexcused past breach tick.
	check(Owner.resume(s, "d2", 150)["outcome"]
		== "overdue", "resumed overdue not breached")
	var br = Owner.advance(s, "d2", 201)
	check(br["outcome"] == "breached"
		and br["sanction"] == "reported_default",
		"unexcused past breach tick breached")
	check(not Owner.discharge(s, "d2", "office",
		202)["ok"], "breached not discharged")
	# Conflicting duties one tile: round 35 rank.
	check(Owner.create(s, "c1", "t3", "custom",
		"digger2", "burrow", "dig", 100, 200,
		0)["ok"], "custom duty")
	var win = Owner.create(s, "c2", "t3", "mandate",
		"digger3", "office", "dig", 100, 200, 1)
	check(win["outcome"] == "pending"
		and s["duties"]["c1"]["state"]
			== "suspended_conflict",
		"higher rank wins, loser suspended")
	var lose = Owner.create(s, "c3", "t3", "mandate",
		"digger4", "office", "dig", 100, 200, 2)
	check(lose["outcome"] == "suspended_conflict"
		and s["duties"]["c2"]["state"] == "pending",
		"equal rank earlier stands")
	# Delegation keeps liable, substitution replaces.
	check(Owner.create(s, "g1", "t4", "contract",
		"builder2", "player", "build", 500, 600,
		0)["ok"], "contract duty")
	var del = Owner.delegate(s, "g1", "builder3",
		false, 10)
	check(del["ok"] and del["liable"] == "builder2"
		and s["duties"]["g1"]["obligor"] == "builder3",
		"delegation original liable")
	var sub = Owner.delegate(s, "g1", "builder4",
		true, 11)
	check(sub["ok"] and sub["liable"] == "builder4",
		"substitution replaces liable")
	# Transfer on death/appointment/absence binds
	# successor, transferred distinct discharged.
	var tr = Owner.transfer(s, "g1", "builder5",
		"death", 12)
	check(tr["ok"] and tr["outcome"] == "transferred"
		and int(tr["deadline"]) == 500
		and s["duties"]["g1"]["state"]
			== "transferred",
		"transfer on death preserves terms")
	check(Owner.perform(s, "g1", false, 13)["outcome"]
		== "fulfilled", "successor performs")
	check(not Owner.transfer(s, "g1", "builder6",
		"appointment", 14)["ok"],
		"fulfilled not transferred")
	check(not Owner.transfer(s, "c2", "unknown",
		"absence", 15)["ok"]
		and not Owner.transfer(s, "c2", "digger9",
			"whim", 15)["ok"],
		"unknown successor/unrowed cause refused")
	# Hazard claims refused by name.
	for claim in [
			"designation_binding_where_availability",
			"unreachable_sanctioned_breach",
			"flooded_silently_discharged",
			"two_duties_no_resolution",
			"fulfilled_as_discharged",
			"pending_as_overdue",
			"breached_as_excused",
			"transferred_as_discharged",
			"no_obligation_as_excused",
			"unknown_as_binding"]:
		check(not Owner.claim_hazard(claim)["ok"],
			"hazard refused " + claim)
	# Roundtrip verbatim, forged saves refused.
	var data = Owner.serialize(s)
	var back = Owner.deserialize(data)
	check(back["ok"]
		and back["state"]["duties"]["d2"]["state"]
			== "breached"
		and back["state"]["duties"]["d1"]["state"]
			== "discharged",
		"roundtrip verbatim")
	var forged = data.duplicate(true)
	forged["duties"]["d2"]["excuse_cause"] = "flooded"
	check(not Owner.deserialize(forged)["ok"],
		"forged breached-with-excuse refused")
	forged = data.duplicate(true)
	forged["duties"]["d1"]["discharged_by"] = "digger1"
	check(not Owner.deserialize(forged)["ok"],
		"forged discharge refused")
	forged = data.duplicate(true)
	forged["duties"]["c2"]["obligor"] = "unknown"
	check(not Owner.deserialize(forged)["ok"],
		"forged unknown obligor refused")
	forged = data.duplicate(true)
	forged["duties"]["c2"]["state"] = "excused"
	forged["duties"]["c2"]["excuse_cause"] = ""
	check(not Owner.deserialize(forged)["ok"],
		"forged excused-no-cause refused")
	var reg := FileAccess.get_file_as_string(
		"res://data/init/verify_register.txt")
	check(reg.contains(
		"ID: VERIFY-53.16-2-25-obligation"),
		"register row present")
	if fails == 0:
		print("verify_prompt_2_25_gate PASS PARTIAL")
	else:
		print("verify_prompt_2_25_gate FAIL fails=",
			fails)
	quit(1 if fails > 0 else 0)
