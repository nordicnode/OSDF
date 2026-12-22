extends SceneTree
## Egg Phase 1 gate, 15 checks, PARTIAL.
## Live (ungated record/save-shape only): nest claim/contents record
## per nest_box building, egg record shape, normalization, save/
## reload, old-save defaults, corrupt-save handling, removal
## tombstone, generic item forbid neighbour.
## BLOCKED, not faked: genuine evidence E1-E5 absent from pinned
## root/shared exchange at execution, so claiming (E1), laying
## timing (E2), clutch (E3), tending (E4), contents UI/captures
## (E5) and hatching are not implemented or claimed here.

var checks: int = 0
var fails: Array = []

func check(name: String, ok: bool, detail: String = "") -> void:
	checks += 1
	if ok:
		print("PASS ", name, " ", detail)
	else:
		fails.append(name)
		print("FAIL ", name, " ", detail)

func _init() -> void:
	var sim := Simulation.new(1337)
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var sz: int = sim.world.surface_z
	var b1: Dictionary = sim.spawn_building("nest_box", "Nest Box", 1, cx + 3, cy, sz)
	var b2: Dictionary = sim.spawn_building("nest_box", "Nest Box", 1, cx + 5, cy, sz)
	var b1id: int = int(b1["id"])
	var b2id: int = int(b2["id"])
	var cl1: Dictionary = sim.get_nest_claim(b1id)
	var cl2: Dictionary = sim.get_nest_claim(b2id)
	check("01-two-boxes-unclaimed-empty", sim.nest_claims.size() == 2 and str(cl1.get("claim_state", "")) == "unclaimed" and str(cl2.get("claim_state", "")) == "unclaimed" and sim.nest_contents_count(b1id) == 0 and sim.nest_contents_count(b2id) == 0 and sim.eggs.size() == 0, "claims=%d eggs=%d" % [sim.nest_claims.size(), sim.eggs.size()])
	var other: Dictionary = sim.spawn_building("bed", "Bed", 1, cx + 7, cy, sz)
	check("02-non-nest-no-record", sim.ensure_nest_claim(int(other["id"])).is_empty() and sim.nest_claims.size() == 2, "claims=%d" % sim.nest_claims.size())
	var hen: Dictionary = sim.spawn_creature("hen", "Hen", "Animal", "animal", "wild", Vector3i(cx + 3, cy + 1, sz))
	cl1["claimer_creature_id"] = int(hen["id"])
	sim.normalize_nest_claims()
	check("03-claim-record-state", str(sim.get_nest_claim(b1id).get("claim_state", "")) == "claimed" and int(sim.get_nest_claim(b1id).get("claimer_creature_id", 0)) == int(hen["id"]), "claimer=%d" % int(hen["id"]))
	var r: Dictionary = sim.register_egg_record("hen", b1id, 4242)
	var egg: Dictionary = r.get("egg", {})
	check("04-egg-record-shape", bool(r.get("ok", false)) and str(egg.get("species", "")) == "hen" and int(egg.get("nest_building_id", 0)) == b1id and int(egg.get("laid_tick", 0)) == 4242 and int(egg.get("forbidden", 0)) == -1 and int(egg.get("item_id", 0)) > 0, "egg=%s" % str(egg))
	check("05-contents-counts", sim.nest_contents_count(b1id) == 1 and sim.nest_contents_count(b2id) == 0 and sim.eggs.size() == 1, "b1=%d b2=%d" % [sim.nest_contents_count(b1id), sim.nest_contents_count(b2id)])
	var items_in: Array = sim.get_items_in_building(sim.get_building_by_id(b1id))
	var egg_items: int = 0
	for it in items_in:
		if str(it.get("kind", "")) == "egg":
			egg_items += 1
	check("06-egg-item-in-box", egg_items == 1, "egg_items=%d" % egg_items)
	check("07-inert-fields", not bool(egg.get("fertilised", true)) and int(egg.get("incubation_progress", -1)) == 0 and int(egg.get("freshness", 0)) == -1, "fertilised/incubation/freshness inert")
	var bad1: Dictionary = sim.register_egg_record("hen", 999999, 1)
	var bad2: Dictionary = sim.register_egg_record("", b1id, 1)
	check("08-invalid-register-rejected", not bool(bad1.get("ok", true)) and not bool(bad2.get("ok", true)) and sim.eggs.size() == 1, "eggs=%d" % sim.eggs.size())
	check("09-generic-forbid-neighbour", sim.set_item_forbidden(int(egg["item_id"]), true) and bool(sim.get_item_by_id(int(egg["item_id"])).get("forbidden", false)) and int(sim.get_egg_record(int(egg["id"])).get("forbidden", 0)) == -1, "item forbid live, egg default still unpinned -1")
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	var cl2r: Dictionary = sim2.get_nest_claim(b1id)
	check("10-save-reload", sim2.nest_claims.size() == 2 and sim2.eggs.size() == 1 and sim2.nest_contents_count(b1id) == 1 and int(cl2r.get("claimer_creature_id", 0)) == int(hen["id"]) and str(sim2.eggs[0].get("species", "")) == "hen" and int(sim2.eggs[0].get("laid_tick", 0)) == 4242 and sim2.next_egg_id > int(egg["id"]), "claims=%d eggs=%d next=%d" % [sim2.nest_claims.size(), sim2.eggs.size(), sim2.next_egg_id])
	var old: Dictionary = sim.serialize(true)
	old.erase("nest_claims")
	old.erase("eggs")
	old.erase("next_egg_id")
	var sim3 := Simulation.deserialize(old)
	check("11-old-save-defaults", sim3.eggs.size() == 0 and sim3.nest_claims.size() == 2 and sim3.nest_contents_count(b1id) == 0 and str(sim3.get_nest_claim(b1id).get("claim_state", "")) == "unclaimed", "claims=%d eggs=%d" % [sim3.nest_claims.size(), sim3.eggs.size()])
	var corrupt: Dictionary = sim.serialize(true)
	corrupt["eggs"] = [corrupt["eggs"][0], corrupt["eggs"][0], "junk", {"id": -5}]
	corrupt["nest_claims"] = [
		{"building_id": b1id, "claimer_creature_id": 999999, "egg_ids": [int(egg["id"]), int(egg["id"]), 777]},
		{"building_id": b1id, "claimer_creature_id": int(hen["id"]), "egg_ids": []},
		{"building_id": 888888, "claimer_creature_id": 0, "egg_ids": []},
		"junk",
	]
	var sim4 := Simulation.deserialize(corrupt)
	check("12-corrupt-normalized", sim4.eggs.size() == 1 and sim4.nest_claims.size() == 2 and int(sim4.get_nest_claim(b1id).get("claimer_creature_id", -1)) == 0 and sim4.nest_contents_count(b1id) == 1, "claims=%d eggs=%d contents=%d" % [sim4.nest_claims.size(), sim4.eggs.size(), sim4.nest_contents_count(b1id)])
	var sim5 := Simulation.new(1337)
	var c1: Dictionary = sim5.spawn_building("nest_box", "Nest Box", 1, sim5.world.camp_x + 3, sim5.world.camp_y, sim5.world.surface_z)
	var c2: Dictionary = sim5.spawn_building("nest_box", "Nest Box", 1, sim5.world.camp_x + 5, sim5.world.camp_y, sim5.world.surface_z)
	sim5.register_egg_record("hen", int(c1["id"]), 7)
	var removed_ok: bool = sim5.remove_building_by_id(int(c2["id"]))
	var tomb: Dictionary = sim5.get_nest_claim(int(c2["id"]))
	check("13-remove-unclaimed-tombstone", removed_ok and bool(tomb.get("removed", false)) and not bool(tomb.get("accessible", true)) and sim5.nest_contents_count(int(c1["id"])) == 1 and sim5.eggs.size() == 1, "tombstone kept, other clutch unchanged")
	var removed_claimed_ok: bool = sim5.remove_building_by_id(int(c1["id"]))
	var tomb2: Dictionary = sim5.get_nest_claim(int(c1["id"]))
	check("14-remove-with-eggs-no-loss", removed_claimed_ok and bool(tomb2.get("removed", false)) and sim5.eggs.size() == 1 and sim5.nest_contents_count(int(c1["id"])) == 1, "eggs=%d contents=%d genuine fate still gated" % [sim5.eggs.size(), sim5.nest_contents_count(int(c1["id"]))])
	var dup_ensure: Dictionary = sim5.ensure_nest_claim(int(c1["id"]))
	check("15-removed-box-no-new-record", dup_ensure.is_empty() and sim5.nest_claims.size() == 2, "claims=%d" % sim5.nest_claims.size())
	if fails.is_empty() and checks == 15:
		print("verify_egg_phase1_gate PASS PARTIAL checks=15")
		quit(0)
	else:
		print("verify_egg_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
