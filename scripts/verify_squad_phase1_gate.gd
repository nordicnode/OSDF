extends SceneTree
## Squad Phase 1 identity/membership gate, 16 checks, PARTIAL.
## Live: 10 positions, assign/unassign, duplicate/occupied/bad/
## ineligible rejection, rename, disband, death vacancy,
## save/reload, old-save normalization, menu actions.
## PARTIAL: uniforms/equipment/schedules/alerts/orders/training/
## combat/barracks are out; renderer soldiers/positions/candidates
## are live (check 16), equip contents remain out
## of Phase 1 scope; genuine 18-scene set was not in the pinned
## root, so no new screens were invented.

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
	var cands: Array = sim.squad_candidates()
	check("01-candidates", cands.size() >= 2, "candidates=%d" % cands.size())
	var sq: Dictionary = sim.add_squad("The Copper Axes")
	var sid: int = int(sq["id"])
	check("02-positions-10-vacant", (sq["positions"] as Array).size() == 10 and sim.squad_member_count(sid) == 0)
	var a: Dictionary = cands[0]
	var b: Dictionary = cands[1]
	var r1: Dictionary = sim.assign_squad_position(sid, 0, int(a["id"]))
	check("03-assign", bool(r1.get("ok", false)) and sim.squad_member_count(sid) == 1 and bool(a.get("military", false)))
	var sq2: Dictionary = sim.add_squad("The Iron Hammers")
	var r2: Dictionary = sim.assign_squad_position(int(sq2["id"]), 0, int(a["id"]))
	check("04-duplicate-rejected", not bool(r2.get("ok", true)) and str(r2.get("reason", "")) == "duplicate")
	var r3: Dictionary = sim.assign_squad_position(sid, 0, int(b["id"]))
	check("05-occupied-rejected", not bool(r3.get("ok", true)) and str(r3.get("reason", "")) == "occupied")
	var r4: Dictionary = sim.assign_squad_position(sid, 10, int(b["id"]))
	check("06-bad-position-rejected", not bool(r4.get("ok", true)) and str(r4.get("reason", "")) == "bad_position")
	b["child"] = true
	var r5: Dictionary = sim.assign_squad_position(sid, 1, int(b["id"]))
	b["child"] = false
	check("07-ineligible-rejected", not bool(r5.get("ok", true)) and str(r5.get("reason", "")) == "ineligible")
	var r6: Dictionary = sim.unassign_squad_position(sid, 0)
	check("08-unassign", bool(r6.get("ok", false)) and sim.squad_member_count(sid) == 0 and not bool(a.get("military", true)))
	sim.assign_squad_position(sid, 0, int(a["id"]))
	sim.assign_squad_position(sid, 1, int(b["id"]))
	sim.rename_squad(sid, "The Renamed Axes")
	check("09-rename-members", str(sim.get_squad(sid)["name"]) == "The Renamed Axes" and sim.squad_member_count(sid) == 2)
	var data: Dictionary = sim.serialize(true)
	var sim2 := Simulation.deserialize(data)
	check("10-save-reload", sim2.squads.size() == 2 and sim2.squad_member_count(sid) == 2 and str(sim2.get_squad(sid)["name"]) == "The Renamed Axes" and sim2.next_squad_id > int(sq2["id"]), "squads=%d members=%d next=%d" % [sim2.squads.size(), sim2.squad_member_count(sid), sim2.next_squad_id])
	var old: Dictionary = sim.serialize(true)
	for osq in old["squads"]:
		osq.erase("positions")
	var sim3 := Simulation.deserialize(old)
	check("11-old-save-normalized", sim3.squads.size() == 2 and (sim3.squads[0]["positions"] as Array).size() == 10 and sim3.total_squad_members() == 0)
	var dup: Dictionary = sim.serialize(true)
	dup["squads"][1]["positions"][0]["creature_id"] = int(a["id"])
	var sim4 := Simulation.deserialize(dup)
	check("12-old-save-deduped", sim4.total_squad_members() == 2, "members=%d" % sim4.total_squad_members())
	sim.kill_creature(int(b["id"]), "gate test")
	check("13-death-vacates", sim.squad_member_count(sid) == 1, "members=%d" % sim.squad_member_count(sid))
	var rd: Dictionary = sim.disband_squad(sid)
	check("14-disband-clears", bool(rd.get("ok", false)) and sim.get_squad(sid).is_empty() and not bool(a.get("military", true)))
	var entries: Array = MenuSystem.get_screen_entries("military", sim, {})
	var actions: Array = []
	for e in entries:
		actions.append(str(e.get("action", "")))
	check("15-menu-actions", actions.has("squad_disband") and actions.has("squad_assign_candidate") and actions.has("squad_remove_member"), str(actions))
	# 16 renderer live: soldiers count, position member, candidate column.
	var sim5 := Simulation.new(1337)
	var c5: Array = sim5.squad_candidates()
	var sq5: Dictionary = sim5.add_squad("The Copper Axes")
	sim5.assign_squad_position(int(sq5["id"]), 0, int(c5[0]["id"]))
	sim5.assign_squad_position(int(sq5["id"]), 1, int(c5[1]["id"]))
	var grid = TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	var renderer = FortressRenderer.new()
	renderer._render_military_overlay(grid, sim5, {"military_tab": "positions"}, "military")
	var screen: String = ""
	for y in range(grid.rows):
		for x in range(grid.cols):
			screen += CP437.code_to_char(grid._glyphs[y * grid.cols + x])
		screen += "\n"
	var cand_name: String = str(sim5.squad_candidates()[0]["name"]) if not sim5.squad_candidates().is_empty() else ""
	check("16-renderer-live", screen.contains("1 squads, 2 soldiers, 0 active") and screen.contains(str(c5[0]["name"]).substr(0, 10)) and (cand_name.is_empty() or screen.contains(cand_name.substr(0, 10))), "soldiers-line/member/candidate")
	if fails.is_empty() and checks == 16:
		print("verify_squad_phase1_gate PASS PARTIAL checks=16")
		quit(0)
	else:
		print("verify_squad_phase1_gate FAIL checks=%d fails=%s" % [checks, str(fails)])
		quit(1)
