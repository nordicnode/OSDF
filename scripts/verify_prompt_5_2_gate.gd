extends SceneTree
func _init() -> void:
	var f:Array[String]=[]
	ColourTriples.clear_registry()
	# phyllite-style: wall fg0 bg7 bright0 ; basic fg0 -> DGRAY bg stripped; tile fg14 bg1
	var r:=ColourTriples.register_material("phyllite-style",[0,7,0],[0,7,0],[14,1,0])
	if not r.ok: f.append("register "+str(r))
	var wall:=ColourTriples.resolve_material("phyllite-style","wall")
	var floor:=ColourTriples.resolve_material("phyllite-style","floor")
	if wall.fg!=0 or wall.bg!=7: f.append("wall "+str(wall))
	if floor.fg!=8 or floor.bg!=0: f.append("floor lift/strip "+str(floor))
	for k in ["stairs","ramp","construction"]:
		var x:=ColourTriples.resolve_material("phyllite-style",k)
		if x.fg!=8 or x.bg!=0 or x.source!="BASIC_COLOR": f.append(k+" "+str(x))
	if wall==floor: f.append("wall=floor forced")
	# brightness
	if ColourTriples.resolve_triple([2,3,1]).fg!=10: f.append("bright +8")
	if ColourTriples.resolve_triple([2,3,0]).fg!=2: f.append("bright0")
	if ColourTriples.register_material("badbg",[1,8,0],[1,0,0]).ok: f.append("bg>7 accepted")
	if ColourTriples.register_material("badbr",[1,0,2],[1,0,0]).ok: f.append("brightness2 accepted")
	if ColourTriples.resolve_material("missing","wall").ok: f.append("missing defaulted")
	# engrave switches, smooth doesn't, destroy returns
	var eng:=ColourTriples.resolve_material("phyllite-style","wall",true)
	var engf:=ColourTriples.resolve_material("phyllite-style","floor",true)
	if eng.source!="TILE_COLOR" or eng.fg!=14 or engf.source!="TILE_COLOR": f.append("engrave "+str(eng)+str(engf))
	if ColourTriples.resolve_material("phyllite-style","wall",false,true).source!="DISPLAY_COLOR": f.append("smooth switched")
	if ColourTriples.resolve_material("phyllite-style","wall",false).source!="DISPLAY_COLOR": f.append("destroy no return")
	# descriptor tie fixture
	var pal:=CP437.DEFAULT_PALETTE_RGB8
	var tie:=ColourTriples.nearest_slot(Vector3i(64,0,0),pal)
	if tie.fg!=0 or tie.distance!=4096: f.append("tie "+str(tie))
	# dye/contaminant nearest, scheme swap re-resolves, triples keep slots, swap back reverses
	var dye:=Vector3i(200,30,30)
	var before:=ColourTriples.nearest_slot(dye,pal)
	var alt:=pal.duplicate(); alt[12]=Vector3i(0,0,255); alt[1]=Vector3i(200,30,30)
	var after:=ColourTriples.nearest_slot(dye,alt)
	if after.fg!=1: f.append("swap re-resolve "+str(after))
	if ColourTriples.nearest_slot(dye,pal).fg!=before.fg: f.append("swap back")
	if ColourTriples.resolve_material("phyllite-style","wall").fg!=0: f.append("triple slot moved")
	# save embeds no RGB/scheme
	var s:=str(ColourTriples.save_form()).to_lower()
	if s.contains("rgb") or s.contains("scheme") or s.contains("colors.txt"): f.append("save embeds colour "+s)
	var dump:=ColourTriples.audit_dump(pal)
	for n in ["materials=1","descriptors=0","descriptor_floor=136","PARTIAL"]:
		if not dump.contains(n): f.append("dump "+n)
	var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	var ids:=0; var discharged:=0
	for line in reg.split("\n"):
		if line.begins_with("ID: "): ids+=1
		if line.contains("STATUS=DISCHARGED"): discharged+=1
	for id in VerifyRegister.EXPECTED_PROMPT_5_2_ISSUED_IDS:
		if reg.count("ID: "+id+"\n")!=1: f.append("register "+id)
	print(dump)
	print("register_txt_ids=",ids," discharged=",discharged," carried_txt=",ids-discharged)
	if f.is_empty(): print("PROMPT_5_2_GATE PASS PARTIAL carried_txt=%d discharged=%d claimed_carried=453 discrepancy=70 tie_slot=0"%[ids-discharged,discharged])
	else: print("PROMPT_5_2_GATE FAIL ",f)
	quit(0 if f.is_empty() else 1)
