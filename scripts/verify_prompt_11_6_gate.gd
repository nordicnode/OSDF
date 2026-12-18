extends SceneTree
func _init() -> void:
	var fails: Array[String] = []
	var check := func(name: String, cond: bool) -> void:
		if not cond: fails.append(name)
	# five shapes geometry 80x25
	var g1 := BoxModal.geometry("Hi.", 80, 25)
	check.call("short clamp 24x5 centre", g1["box_w"]==24 and g1["box_h"]==5 and g1["left"]==28 and g1["top"]==10)
	var g2 := BoxModal.geometry("x".repeat(60), 80, 25)
	check.call("60cell 64 wide nowrap", g2["box_w"]==64 and (g2["wrapped"] as Array).size()==1 and g2["left"]==8)
	var parts: Array[String] = []
	for i in range(17): parts.append("line%d" % i)
	var t17 := "\n".join(parts)
	var g3 := BoxModal.geometry(t17, 80, 25)
	check.call("17 lines 21h 1page close", g3["box_h"]==21 and g3["pages"]==1 and g3["hint"]=="Enter: Close")
	var g4 := BoxModal.geometry(t17+"\nline17", 80, 25, 0)
	var g4b := BoxModal.geometry(t17+"\nline17", 80, 25, 1)
	check.call("18 lines 2pages more", g4["pages"]==2 and g4["hint"]=="Enter: More" and (g4b["page_lines"] as Array).size()==1 and g4b["hint"]=="Enter: Close")
	var g5 := BoxModal.geometry("y".repeat(61), 80, 25)
	check.call("word hard split 60", (g5["wrapped"] as Array).size()==2 and str(g5["wrapped"][0]).length()==60 and str(g5["wrapped"][1])=="y")
	# odd/even corners formula 80/81
	for cols in [80,81]:
		var g := BoxModal.geometry("x".repeat(59), cols, 25)
		check.call("formula cols%d"%cols, g["box_w"]==63 and g["left"]==int(floor(float(cols-63)/2.0)))
	# render cells: border/title/hint/colours/indent, restore = underlying untouched outside
	var grid := TerminalGrid.new()
	grid.size = Vector2(80 * TerminalGrid.BASE_CELL_W, 25 * TerminalGrid.BASE_CELL_H)
	grid._rebuild_grid_size()
	grid.fill_rect(0,0,80,25,CP437.G_SPACE,CP437.LGRAY,CP437.BLACK)
	grid.put_text(0,0,"UNDER",CP437.LGREEN,CP437.BLACK)
	var ui := {"popup_queue":[{"text":"The dead walk. Hide while you still can!","event_type":"UNDEAD_ATTACK","involved_entities":[{"name":"SecretEpithet"}],"date_str":"SECRETDATE"}], "box_page":0}
	var r := BoxModal.render(grid, ui)
	check.call("render rect", r.size.x>=24 and r.size.y==5)
	check.call("corner TL 218 white", grid.get_cell_debug(r.position.x,r.position.y)["glyph"]==218 and grid.get_cell_debug(r.position.x,r.position.y)["fg"]==CP437.WHITE)
	check.call("top border unbroken no title", grid.get_cell_debug(r.position.x+2,r.position.y)["glyph"]==196)
	check.call("text indent2 lgray", grid.get_cell_debug(r.position.x+2,r.position.y+1)["fg"]==CP437.LGRAY)
	check.call("hint dgray row", grid.get_cell_debug(r.position.x+2,r.position.y+r.size.y-2)["fg"]==CP437.DGRAY)
	check.call("underlying intact", grid.get_cell_debug(0,0)["fg"]==CP437.LGREEN)
	# queue cap/coalesce/order
	var pend: Array = []
	for i in range(31): pend.append({"event_type":"SIEGE","seq":i+2,"id":i+2})
	check.call("cap coalesce same", BoxModal.enqueue_decision(1,pend,{"event_type":"SIEGE"})["action"]=="coalesce")
	check.call("cap drop distinct", BoxModal.enqueue_decision(1,pend,{"event_type":"OTHER"})["action"]=="drop_incoming")
	check.call("below cap enqueue", BoxModal.enqueue_decision(1,[],{"event_type":"SIEGE"})["action"]=="enqueue")
	var sorted := BoxModal.sort_pending([{"seq":3},{"seq":1},{"seq":2}])
	check.call("order seq", int(sorted[0]["seq"])==1 and int(sorted[2]["seq"])==3)
	# dismissal timing: two while paused resolve same first tick after unpause
	var ui2 := {"paused":true}
	BoxModal.record_dismissal_intent(ui2,{"seq":2,"id":2},10)
	BoxModal.record_dismissal_intent(ui2,{"seq":1,"id":1},10)
	BoxModal.apply_dismissal_intents(ui2,11,true)
	check.call("paused no resolve", int(ui2["box_dismissal_intents"][0]["resolution_tick"])==-1)
	BoxModal.apply_dismissal_intents(ui2,12,false)
	check.call("both resolve tick12", int(ui2["box_dismissal_intents"][0]["resolution_tick"])==12 and int(ui2["box_dismissal_intents"][1]["resolution_tick"])==12)
	# disclosure/stale/failure
	var d := BoxModal.disclosure_for("MEGABEAST_ARRIVAL")
	check.call("disclosure generic no recenter", d["name_shown"]=="generic" and d["recenter"]==false and d["queue_count_shown"]==true)
	check.call("stale generic", BoxModal.display_text({"text":"Named Beast","subject_deleted":true})=="Something has happened.")
	check.call("precedence box top", BoxModal.PRECEDENCE[0]=="box")
	# register
	var reg := FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in BoxModal.VRF_IDS:
		check.call("register "+id, reg.count("ID: "+id+"\n")==1)
	check.call("vrf 12", BoxModal.VRF_IDS.size()==12)
	if fails.is_empty():
		print("PROMPT_11_6_GATE PASS PARTIAL carried=244 discharged=0 open=", ",".join(BoxModal.VRF_IDS))
		quit(0)
	else:
		print("PROMPT_11_6_GATE FAIL ", fails)
		quit(1)
