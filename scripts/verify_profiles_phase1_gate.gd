extends SceneTree
## Profiles Phase 1 gate, 12 checks, PARTIAL.
## Live (ungated record/save-shape only): 1 workshop profile record
## per workshop building (building_id, allowed_worker_ids,
## minimum_skill, maximum_skill), storage round-trip, normalize/
## dedupe/corrupt handling, save/reload, old-save defaults,
## workshop removal record half, non-workshop rejection.
## Empty allowed list and -1 bounds are PROVISIONAL stored
## representations pending P2/P3, not genuine defaults.
## BLOCKED, not faked: genuine evidence P1-P4 absent at execution
## (supplier nordicnode009@gmail.com, 0/4 discharged), so P screen
## UI (P1), empty-list/default semantics (P2), skill-range entry/
## limits/inclusivity/read-skill (P3), eligibility permit/prevent
## and job fate (P4), queued-tightening/death/removal job fates
## (draft items 5-6) and captures 01-08+09 are not implemented or
## claimed here. Job eligibility does not read the profile yet.

var checks: int = 0
var fails: Array = []

func check(name: String, ok: bool, detail: String = "") -> void:
	checks += 1
	if ok:
		print("PASS ", name, " ", detail)
	else:
		fails.append(name)
		print("FAIL ", name, " ", detail)

func workshop_count(sim) -> int:
	var n: int = 0
	for b in sim.buildings:
		if str(b.get("kind", "")) == "workshop":
			n += 1
	return n

func _init() -> void:
	var sim := Simulation.new(1337)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var sz: int = sim.world.surface_z
	var base_w: int = workshop_count(sim)
	sim.normalize_workshop_profiles()
	var base_p: int = sim.workshop_profiles.size()
	var w1: Dictionary = sim.spawn_building("workshop", "Mason's Workshop", 1, cx + 3, cy, sz, {"workshop_type": "mason"})
	var w2: Dictionary = sim.spawn_building("workshop", "Craftsdwarf's Workshop", 1, cx + 7, cy, sz, {"workshop_type": "craftsdwarf"})
	var w1id: int = int(w1["id"])
	var w2id: int = int(w2["id"])
	var pr1: Dictionary = sim.get_workshop_profile(w1id)
	check("01-record-per-workshop", base_p == base_w and sim.workshop_profiles.size() == base_p + 2 and workshop_count(sim) == base_w + 2 and not pr1.is_empty() and (pr1.get("allowed_worker_ids", []) as Array).is_empty() and int(pr1.get("minimum_skill", 0)) == -1 and int(pr1.get("maximum_skill", 0)) == -1, "workshops=%d profiles=%d provisional empty/-1" % [workshop_count(sim), sim.workshop_profiles.size()])
	var bed: Dictionary = sim.spawn_building("bed", "Bed", 1, cx + 11, cy, sz)
	check("02-non-workshop-no-record", sim.ensure_workshop_profile(int(bed["id"])).is_empty() and not bool(sim.set_workshop_profile(int(bed["id"]), [1], 0, 1).get("ok", true)) and not bool(sim.set_workshop_profile(999999, [1], 0, 1).get("ok", true)) and sim.workshop_profiles.size() == base_p + 2, "profiles=%d" % sim.workshop_profiles.size())
	var cits: Array = []
	for c in sim.creatures:
		if str(c.get("faction", "")) in ["citizen", "fortress"] and bool(c.get("alive", true)):
			cits.append(c)
	var cid1: int = int(cits[0]["id"]) if cits.size() > 0 else 101
	var cid2: int = int(cits[1]["id"]) if cits.size() > 1 else 102
	var r: Dictionary = sim.set_workshop_profile(w1id, [cid1, cid2], 2, 9)
	var stored: Dictionary = sim.get_workshop_profile(w1id)
	var other: Dictionary = sim.get_workshop_profile(w2id)
	check("03-storage-roundtrip", bool(r.get("ok", false)) and (stored.get("allowed_worker_ids", []) as Array) == [cid1, cid2] and int(stored.get("minimum_skill", 0)) == 2 and int(stored.get("maximum_skill", 0)) == 9 and (other.get("allowed_worker_ids", []) as Array).is_empty() and int(other.get("minimum_skill", 0)) == -1, "allowed=[%d,%d] min=2 max=9 other untouched" % [cid1, cid2])
	sim.set_workshop_profile(w1id, [cid1, cid1, 0, -5, cid2], 2, 9)
	var dedup: Dictionary = sim.get_workshop_profile(w1id)
	check("04-allowed-dedupe-normalize", (dedup.get("allowed_worker_ids", []) as Array) == [cid1, cid2], "allowed=%s" % str(dedup.get("allowed_worker_ids", [])))
	sim.set_workshop_profile(w1id, [], -1, -1)
	var cleared: Dictionary = sim.get_workshop_profile(w1id)
	var cleared_ok: bool = (cleared.get("allowed_worker_ids", []) as Array).is_empty() and int(cleared.get("minimum_skill", 0)) == -1 and int(cleared.get("maximum_skill", 0)) == -1
	sim.set_workshop_profile(w1id, [cid1], 2, 9)
	check("05-clear-and-restore-storage", cleared_ok and (sim.get_workshop_profile(w1id).get("allowed_worker_ids", []) as Array) == [cid1], "clear storage only; genuine clear semantics P2 BLOCKED")
	sim.set_workshop_profile(w2id, [cid2], 10, 3)
	var inv: Dictionary = sim.get_workshop_profile(w2id)
	check("06-min-above-max-stored-as-entered", int(inv.get("minimum_skill", 0)) == 10 and int(inv.get("maximum_skill", 0)) == 3, "min=10 max=3; genuine handling P3 BLOCKED, not invented")
	var data: Dictionary = sim.serialize(true)
	var key_count: int = 1 if data.has("workshop_profiles") else 0
	var sim2 := Simulation.deserialize(data)
	var rp1: Dictionary = sim2.get_workshop_profile(w1id)
	var rp2: Dictionary = sim2.get_workshop_profile(w2id)
	check("07-save-reload", key_count == 1 and sim2.workshop_profiles.size() == sim.workshop_profiles.size() and (rp1.get("allowed_worker_ids", []) as Array) == [cid1] and int(rp1.get("minimum_skill", 0)) == 2 and int(rp1.get("maximum_skill", 0)) == 9 and (rp2.get("allowed_worker_ids", []) as Array) == [cid2] and int(rp2.get("minimum_skill", 0)) == 10 and int(rp2.get("maximum_skill", 0)) == 3, "profiles=%d key=1" % sim2.workshop_profiles.size())
	var data2: Dictionary = sim2.serialize(true)
	var sim2b := Simulation.deserialize(data2)
	check("08-second-cycle-idempotent", sim2b.workshop_profiles.size() == sim2.workshop_profiles.size() and (sim2b.get_workshop_profile(w1id).get("allowed_worker_ids", []) as Array) == [cid1] and int(sim2b.get_workshop_profile(w1id).get("minimum_skill", 0)) == 2, "profiles=%d" % sim2b.workshop_profiles.size())
	var old: Dictionary = sim.serialize(true)
	old.erase("workshop_profiles")
	var sim3 := Simulation.deserialize(old)
	var invented: int = 0
	for pr in sim3.workshop_profiles:
		if not (pr.get("allowed_worker_ids", []) as Array).is_empty() or int(pr.get("minimum_skill", -1)) != -1 or int(pr.get("maximum_skill", -1)) != -1:
			invented += 1
	check("09-old-save-defaults", sim3.workshop_profiles.size() == workshop_count(sim3) and invented == 0 and not sim3.get_workshop_profile(w1id).is_empty(), "profiles=%d workshops=%d invented=%d" % [sim3.workshop_profiles.size(), workshop_count(sim3), invented])
	var corrupt: Dictionary = sim.serialize(true)
	corrupt["workshop_profiles"] = [
		{"building_id": w1id, "allowed_worker_ids": [cid1, cid1, "junk", 0], "minimum_skill": -99, "maximum_skill": 9},
		{"building_id": w1id, "allowed_worker_ids": [cid2], "minimum_skill": 1, "maximum_skill": 1},
		{"building_id": 888888, "allowed_worker_ids": [cid1], "minimum_skill": 1, "maximum_skill": 2},
		{"building_id": int(bed["id"]), "allowed_worker_ids": [cid1], "minimum_skill": 1, "maximum_skill": 2},
		"junk",
	]
	var sim4 := Simulation.deserialize(corrupt)
	var cp1: Dictionary = sim4.get_workshop_profile(w1id)
	check("10-corrupt-normalized", sim4.workshop_profiles.size() == workshop_count(sim4) and (cp1.get("allowed_worker_ids", []) as Array) == [cid1] and int(cp1.get("minimum_skill", 0)) == -1 and int(cp1.get("maximum_skill", 0)) == 9 and sim4.get_workshop_profile(888888).is_empty() and sim4.get_workshop_profile(int(bed["id"])).is_empty(), "profiles=%d workshops=%d" % [sim4.workshop_profiles.size(), workshop_count(sim4)])
	var before: int = sim.workshop_profiles.size()
	var w2_before: Dictionary = sim.get_workshop_profile(w2id).duplicate(true)
	var removed_ok: bool = sim.remove_building_by_id(w1id)
	var w2_after: Dictionary = sim.get_workshop_profile(w2id)
	check("11-remove-workshop-record", removed_ok and sim.workshop_profiles.size() == before - 1 and sim.get_workshop_profile(w1id).is_empty() and (w2_after.get("allowed_worker_ids", []) as Array) == (w2_before.get("allowed_worker_ids", []) as Array) and int(w2_after.get("minimum_skill", 0)) == int(w2_before.get("minimum_skill", 0)), "profiles %d->%d other unchanged; job fate draft-item-6 BLOCKED" % [before, sim.workshop_profiles.size()])
	var w3: Dictionary = sim.spawn_building("workshop", "Mason's Workshop", 1, cx + 3, cy, sz, {"workshop_type": "mason"})
	var pr3: Dictionary = sim.get_workshop_profile(int(w3["id"]))
	check("12-recreated-fresh-record", int(w3["id"]) != w1id and not pr3.is_empty() and (pr3.get("allowed_worker_ids", []) as Array).is_empty() and int(pr3.get("minimum_skill", 0)) == -1 and int(pr3.get("maximum_skill", 0)) == -1 and sim.workshop_profiles.size() == before, "profiles=%d old profile not resurrected" % sim.workshop_profiles.size())
	print("BLOCKED P1-ui P2-defaults P3-range P4-eligibility draft5-tighten draft6-death-removal-job captures=0/8+9 evidence=0/4")
	if fails.is_empty() and checks == 12:
		print("verify_profiles_phase1_gate PASS PARTIAL checks=12")
		quit(0)
	else:
		print("verify_profiles_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
