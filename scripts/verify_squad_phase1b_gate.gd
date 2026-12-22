extends SceneTree
## Squad Phase 1b gate, 18 checks, PARTIAL.
## Live (ungated count/column plumbing only):
## FortressRenderer.squad_positions_state reads simulation truth:
## squad rows, soldiers/members assigned total, selected squad
## 10 positions with member/vacant, candidate rows/count/order.
## Existing positions screen text/layout preserved; simulation.gd
## read-only in this split, no selector invented.
## BLOCKED, not faked: genuine S1-S18 absent at execution
## (supplier nordicnode009@gmail.com, 0/18 discharged), so
## selector keys/cursor/strings/colours/paging (S1-S10 core),
## active definition (state active=-1, schedules/alerts duty
## unpinned), leader rendering, occupied/duplicate surfacing,
## edges S11-S18 behaviour/UI and captures 01-18 are not
## implemented or claimed here. Assign/remove below use Phase 1
## simulation actions only to prove plumbing reflects truth.

var checks: int = 0
var fails: Array = []

func check(name: String, ok: bool, detail: String = "") -> void:
	checks += 1
	if ok:
		print("PASS ", name, " ", detail)
	else:
		fails.append(name)
		print("FAIL ", name, " ", detail)

func state(sim, sel: int = 0) -> Dictionary:
	return FortressRenderer.squad_positions_state(sim, sel)

func cand_ids(st: Dictionary) -> Array:
	var out: Array = []
	for c in st.get("candidates", []):
		out.append(int(c.get("id", 0)))
	return out

func _init() -> void:
	var sim := Simulation.new(1337)
	var st0: Dictionary = state(sim)
	check("01-zero-squads-state", int(st0.get("squad_count", -1)) == 0 and int(st0.get("soldiers", -1)) == 0 and int(st0.get("selected_index", 0)) == -1 and (st0.get("positions", []) as Array).is_empty() and int(st0.get("candidate_count", -1)) == sim.squad_candidates().size() and int(st0.get("active", 0)) == -1 and bool(st0.get("active_blocked", false)), "squads=0 soldiers=0 candidates=%d active=BLOCKED" % int(st0.get("candidate_count", -1)))
	# Fixture: 20 eligible dwarves total for full/zero-candidate plumbing.
	var cx: int = sim.world.camp_x
	var cy: int = sim.world.camp_y
	var sz: int = sim.world.surface_z
	var need: int = 20 - sim.squad_candidates().size()
	for i in range(maxi(0, need)):
		sim.spawn_creature("dwarf", "Plumbing Dwarf %02d" % (i + 1), "Peasant", "fortress", "worker", Vector3i(cx + 3 + i, cy + 3, sz), {})
	var sq: Dictionary = sim.add_squad("The Copper Axes")
	var sid: int = int(sq["id"])
	var st1: Dictionary = state(sim, 0)
	check("02-create-10-vacant", int(st1.get("squad_count", -1)) == 1 and (st1.get("positions", []) as Array).size() == 10 and int(st1.get("filled_count", -1)) == 0 and int(st1.get("vacant_count", -1)) == 10 and int(st1.get("candidate_count", -1)) == 20, "positions=10 vacant=10 candidates=%d" % int(st1.get("candidate_count", -1)))
	var sim_cand_ids: Array = []
	for c in sim.squad_candidates():
		sim_cand_ids.append(int(c["id"]))
	check("03-candidate-order-count", cand_ids(st1) == sim_cand_ids and sim_cand_ids.size() == 20, "candidates=20 order=simulation")
	var cand2: Dictionary = sim.squad_candidates()[1]
	sim.assign_squad_position(sid, 2, int(cand2["id"]))
	var st2: Dictionary = state(sim, 0)
	var pos2: Array = st2.get("positions", [])
	check("04-assign-position3-plumbing", int(pos2[2].get("creature_id", 0)) == int(cand2["id"]) and str(pos2[2].get("name", "")) == str(cand2["name"]) and int(st2.get("filled_count", -1)) == 1 and int(st2.get("vacant_count", -1)) == 9, "filled=1 vacant=9 pos3=%d" % int(cand2["id"]))
	check("05-assigned-leaves-candidates", int(st2.get("candidate_count", -1)) == 19 and not cand_ids(st2).has(int(cand2["id"])), "candidates=19")
	check("06-soldiers-members-active-blocked", int(st2.get("soldiers", -1)) == 1 and int(st2.get("members", -1)) == 1 and int(st2.get("soldiers", -1)) == sim.total_squad_members() and int(st2.get("active", 0)) == -1 and bool(st2.get("active_blocked", false)), "soldiers=1 members=1 active=BLOCKED")
	var cand1: Dictionary = sim.squad_candidates()[0]
	sim.assign_squad_position(sid, 0, int(cand1["id"]))
	var st3: Dictionary = state(sim, 0)
	check("07-assign-position1-plumbing", int((st3.get("positions", []) as Array)[0].get("creature_id", 0)) == int(cand1["id"]) and int(st3.get("soldiers", -1)) == 2 and int(st3.get("candidate_count", -1)) == 18, "soldiers=2 candidates=18 leader-rendering=BLOCKED-S7")
	var occ_cand: Dictionary = sim.squad_candidates()[0]
	var occ: Dictionary = sim.assign_squad_position(sid, 2, int(occ_cand["id"]))
	var st4: Dictionary = state(sim, 0)
	check("08-occupied-rejected-unchanged", not bool(occ.get("ok", true)) and str(occ.get("reason", "")) == "occupied" and int(st4.get("soldiers", -1)) == 2 and int((st4.get("positions", []) as Array)[2].get("creature_id", 0)) == int(cand2["id"]), "reason=occupied soldiers=2 surfacing=BLOCKED-S8")
	var sq2: Dictionary = sim.add_squad("The Iron Hammers")
	var sid2: int = int(sq2["id"])
	var dup: Dictionary = sim.assign_squad_position(sid2, 0, int(cand1["id"]))
	var st5a: Dictionary = state(sim, 0)
	var st5b: Dictionary = state(sim, 1)
	check("09-duplicate-second-squad-rejected", not bool(dup.get("ok", true)) and str(dup.get("reason", "")) == "duplicate" and int(st5a.get("selected_member_count", -1)) == 2 and int(st5b.get("selected_member_count", -1)) == 0 and int(st5b.get("soldiers", -1)) == 2, "squad1=2 squad2=0 soldiers=2")
	sim.unassign_squad_position(sid, 2)
	var st6: Dictionary = state(sim, 0)
	check("10-remove-position3-plumbing", bool((st6.get("positions", []) as Array)[2].get("vacant", false)) and int((st6.get("positions", []) as Array)[0].get("creature_id", 0)) == int(cand1["id"]) and int(st6.get("soldiers", -1)) == 1 and cand_ids(st6).has(int(cand2["id"])) and int(st6.get("candidate_count", -1)) == 19, "soldiers=1 candidates=19 pos1-untouched")
	sim.rename_squad(sid, "The Renamed Axes")
	var st7: Dictionary = state(sim, 0)
	check("11-rename-squad-row", str(st7.get("selected_squad_name", "")) == "The Renamed Axes" and str((st7.get("squads", []) as Array)[0].get("name", "")) == "The Renamed Axes" and int((st7.get("squads", []) as Array)[0].get("member_count", -1)) == 1, "name=The Renamed Axes members=1 rename-ui=BLOCKED-S17")
	var st8a: Dictionary = state(sim, 0)
	var st8b: Dictionary = state(sim, 1)
	var st8c: Dictionary = state(sim, 99)
	check("12-selected-squad-isolation-clamp", int(st8a.get("selected_squad_id", 0)) == sid and int(st8b.get("selected_squad_id", 0)) == sid2 and int(st8c.get("selected_index", -1)) == 1 and int(st8a.get("filled_count", -1)) == 1 and int(st8b.get("filled_count", -1)) == 0, "sel0=%d sel1=%d clamp=1" % [sid, sid2])
	check("13-candidate-list-complete", int(st8a.get("candidate_count", -1)) == 19 and cand_ids(st8a).size() == 19 and cand_ids(st8a) == cand_ids(st8b), "candidates=19 paging-ui=BLOCKED-S13")
	# Fill squad 1 to 10/10 from live candidates.
	for p in range(10):
		if int((state(sim, 0).get("positions", []) as Array)[p].get("creature_id", 0)) <= 0:
			var next_cand: Dictionary = sim.squad_candidates()[0]
			sim.assign_squad_position(sid, p, int(next_cand["id"]))
	var st9: Dictionary = state(sim, 0)
	check("14-full-10-of-10-plumbing", int(st9.get("filled_count", -1)) == 10 and int(st9.get("vacant_count", -1)) == 0 and int(st9.get("selected_member_count", -1)) == 10 and int(st9.get("soldiers", -1)) == 10, "filled=10 vacant=0 soldiers=10 full-ui=BLOCKED-S11")
	for p2 in range(10):
		var next_cand2: Dictionary = sim.squad_candidates()[0]
		sim.assign_squad_position(sid2, p2, int(next_cand2["id"]))
	var st10: Dictionary = state(sim, 1)
	check("15-zero-candidates-plumbing", int(st10.get("candidate_count", -1)) == 0 and (st10.get("candidates", []) as Array).is_empty() and int(st10.get("soldiers", -1)) == 20 and int(st10.get("filled_count", -1)) == 10, "candidates=0 soldiers=20 empty-ui=BLOCKED-S12")
	var victim_id: int = int((st10.get("positions", []) as Array)[0].get("creature_id", 0))
	sim.kill_creature(victim_id, "gate test")
	var st11: Dictionary = state(sim, 1)
	check("16-death-vacancy-plumbing", bool((st11.get("positions", []) as Array)[0].get("vacant", false)) and int(st11.get("filled_count", -1)) == 9 and int(st11.get("soldiers", -1)) == 19 and not cand_ids(st11).has(victim_id), "filled=9 soldiers=19 death-ui=BLOCKED-S16")
	sim.disband_squad(sid2)
	var st12: Dictionary = state(sim, 0)
	check("17-disband-members-return", int(st12.get("squad_count", -1)) == 1 and int(st12.get("soldiers", -1)) == 10 and int(st12.get("candidate_count", -1)) == 9 and int(st12.get("filled_count", -1)) == 10, "squads=1 soldiers=10 candidates=9 disband-ui=BLOCKED-S18")
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	var st13: Dictionary = state(sim2, 0)
	var old: Dictionary = sim.serialize(true)
	for osq in old["squads"]:
		osq.erase("positions")
	var sim3 := Simulation.deserialize(old)
	var st14: Dictionary = state(sim3, 0)
	var grid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var renderer = FortressRenderer.new()
	renderer._render_military_overlay(grid, sim2, {"military_tab": "positions"}, "military")
	var screen: String = ""
	for y in range(grid.rows):
		for x in range(grid.cols):
			screen += CP437.code_to_char(grid._glyphs[y * grid.cols + x])
		screen += "\n"
	check("18-save-reload-old-save-grid", int(st13.get("soldiers", -1)) == 10 and int(st13.get("candidate_count", -1)) == 9 and (st13.get("positions", []) as Array).size() == 10 and (st14.get("positions", []) as Array).size() == 10 and int(st14.get("filled_count", -1)) == 0 and screen.contains("1 squads, 10 soldiers, 0 active"), "reload soldiers=10 candidates=9 old filled=0 grid=live")
	print("BLOCKED S1-S10-selector-count-ui active-definition S11-S18-edges captures=0/18 evidence=0/18 supplier=nordicnode009@gmail.com")
	if fails.is_empty() and checks == 18:
		print("verify_squad_phase1b_gate PASS PARTIAL checks=18 blocked=S1-S18-ui-active-captures")
		quit(0)
	else:
		print("verify_squad_phase1b_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
