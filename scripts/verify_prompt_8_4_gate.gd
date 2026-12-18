extends SceneTree
func _init() -> void:
	var fails:=0
	var chk:=func(c:bool,m:String)->void:
		if not c: fails+=1; print("FAIL ",m)
	var cat:=TypedSearchNumeric.catalogue()
	chk.call(cat.size()==8,"seed rows 8")
	chk.call(TypedSearchNumeric.has_search("legends"),"legends search")
	chk.call(not TypedSearchNumeric.has_search("manager_order"),"manager disabled no evidence")
	for s in ["units","stocks","military","nobles","health","justice","locations","trade","rooms","assignment"]:
		chk.call(TypedSearchNumeric.route_letter(s,"a")=="hotkey_or_nothing","no search "+s)
	# accented: unaccented must not match accented interim byte_exact
	chk.call(not TypedSearchNumeric.matches("legends","as","Ás"),"accented no magic match")
	chk.call(TypedSearchNumeric.matches("legends","ás","Ás"),"accented exact match")
	chk.call(TypedSearchNumeric.matches("legends","URIST","Urist"),"case insensitive")
	chk.call(TypedSearchNumeric.filter_rows("legends","ur",["Urist","Bomrek"]).size()==1,"filter")
	chk.call(TypedSearchNumeric.filter_rows("units","ur",["Urist","Bomrek"]).size()==2,"units unfiltered")
	# numeric bounds clamp/reject/esc/empty/plusminus
	var s:=TypedSearchNumeric.numeric_open("manager_quantity",5)
	s["text"]="99999"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==9999,"manager clamp max")
	s=TypedSearchNumeric.numeric_open("manager_quantity",5); s["text"]="0"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==1,"manager clamp min")
	s=TypedSearchNumeric.numeric_open("profile_bound",50); s["text"]="101"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==50,"profile reject above")
	s=TypedSearchNumeric.numeric_open("worldgen_seed",42); s["text"]="2147483648"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==42,"seed reject above")
	s=TypedSearchNumeric.numeric_open("stockpile_maximum",7); s["text"]="123"; s=TypedSearchNumeric.numeric_key(s,"esc")
	chk.call(int(s["value"])==7 and bool(s["cancelled"]),"esc restore")
	s=TypedSearchNumeric.numeric_open("export_width",80); s["text"]=""; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(int(s["value"])==80,"empty restore")
	s=TypedSearchNumeric.numeric_open("manager_quantity",9999); s=TypedSearchNumeric.numeric_key(s,"+")
	chk.call(str(s["text"])=="9999","plus no wrap")
	s=TypedSearchNumeric.numeric_open("worldgen_seed",42); s=TypedSearchNumeric.numeric_key(s,"+")
	chk.call(str(s["text"])=="42","seed plus inactive")
	s=TypedSearchNumeric.numeric_open("manager_quantity",5); s["text"]="007"; s=TypedSearchNumeric.numeric_key(s,"enter")
	chk.call(str(s["text"])=="7","leading zeroes normalised")
	var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-8.4-typed-search-seed-1","VRF-8.4-typed-search-seed-2","VRF-8.4-typed-search-seed-3","VRF-8.4-typed-search-seed-4","VRF-8.4-numeric-bounds","VRF-8.4-numeric-plus-minus","VRF-8.4-numeric-seed","VRF-8.4-numeric-empty-esc"]:
		chk.call(reg.count("ID: "+id)==1,"register once "+id)
	print("PROMPT_8_4_GATE ","PASS" if fails==0 else "FAIL"," PARTIAL fails=",fails," seed_rows=",cat.size())
	quit(1 if fails else 0)
