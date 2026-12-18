class_name TypedSearchNumeric
extends RefCounted
## Prompt 8.4 PARTIAL. Prompt 8.5 owns final catalogue; these are seed rows.
## Evidenced opening keys quoted real 0.47.05 interface.txt:
## LEGENDS_STRING_FILTER f, IMAGE_CREATOR_FILTER f, A_SEARCH L,
## A_COMPOSE_FILTER f, A_LOG_FILTER f, BUILDJOB_DETAILS_FILTER f,
## ARENA_TREE_FILTER f. Semantics interim candidate/project-chosen non-classic
## behind VRF-8.4-typed-search-seed-*; manager/trade/rooms/assignment have
## no filter binding in interface.txt, so no search ships there (manager
## row is verify-before-implementing seed, disabled until evidence).
static func catalogue() -> Array:
	return [
		{"screen":"legends","open_key":"f","evidence":"interface.txt LEGENDS_STRING_FILTER [KEY:f]","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"clear_then_leave","clear":"backspace_to_empty","backspace":"delete_last","enter":"confirm_selection","selection":"first_match","persist":false,"enabled":true},
		{"screen":"manager_order","open_key":"","evidence":"none in interface.txt; verify-before-implementing","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"leave","clear":"esc","backspace":"delete_last","enter":"confirm_quantity_entry","selection":"retain_if_match_else_first","persist":false,"enabled":false},
		{"screen":"image_creator","open_key":"f","evidence":"interface.txt IMAGE_CREATOR_FILTER [KEY:f]","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"clear_then_leave","clear":"backspace_to_empty","backspace":"delete_last","enter":"confirm_selection","selection":"first_match","persist":false,"enabled":true},
		{"screen":"adventure_search","open_key":"L","evidence":"interface.txt A_SEARCH [KEY:L]","mode":"jump","case":"insensitive","diacritic":"byte_exact","esc":"leave","clear":"esc","backspace":"delete_last","enter":"confirm_selection","selection":"next_match","persist":false,"enabled":true},
		{"screen":"adventure_compose","open_key":"f","evidence":"interface.txt A_COMPOSE_FILTER [KEY:f]","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"clear_then_leave","clear":"backspace_to_empty","backspace":"delete_last","enter":"confirm_selection","selection":"first_match","persist":false,"enabled":true},
		{"screen":"adventure_log","open_key":"f","evidence":"interface.txt A_LOG_FILTER [KEY:f]","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"clear_then_leave","clear":"backspace_to_empty","backspace":"delete_last","enter":"confirm_selection","selection":"first_match","persist":false,"enabled":true},
		{"screen":"buildjob_details","open_key":"f","evidence":"interface.txt BUILDJOB_DETAILS_FILTER [KEY:f]","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"clear_then_leave","clear":"backspace_to_empty","backspace":"delete_last","enter":"confirm_selection","selection":"first_match","persist":false,"enabled":true},
		{"screen":"arena_tree","open_key":"f","evidence":"interface.txt ARENA_TREE_FILTER [KEY:f]","mode":"filter","case":"insensitive","diacritic":"byte_exact","esc":"clear_then_leave","clear":"backspace_to_empty","backspace":"delete_last","enter":"confirm_selection","selection":"first_match","persist":false,"enabled":true},
	]
static func row_for(screen:String) -> Dictionary:
	for r in catalogue():
		if r["screen"]==screen: return r
	return {}
static func has_search(screen:String) -> bool:
	var r:=row_for(screen)
	return not r.is_empty() and bool(r["enabled"])
## Everywhere else letters are hotkeys, never query accumulation.
static func route_letter(screen:String, ch:String) -> String:
	if has_search(screen): return "search_text"
	return "hotkey_or_nothing"
static func matches(screen:String, query:String, candidate:String) -> bool:
	if query=="": return true
	# byte_exact diacritics interim: lowercasing only, accents must match.
	return candidate.to_lower().contains(query.to_lower())
static func filter_rows(screen:String, query:String, rows:Array) -> Array:
	if not has_search(screen): return rows.duplicate()
	var out:Array=[]
	for r in rows:
		if matches(screen,query,str(r)): out.append(r)
	return out
## Numeric entry: one owner, bounds as data. Interim bounds candidate
## behind VRF-8.4-numeric-*; plus/minus per field, never wrap.
static func numeric_fields() -> Array:
	return [
		{"field":"manager_quantity","min":1,"max":9999,"bound":"clamp","plus_minus":"increment","empty":"restore_previous","leading_zeroes":"normalise","delete":false},
		{"field":"stockpile_maximum","min":0,"max":9999,"bound":"clamp","plus_minus":"increment","empty":"restore_previous","leading_zeroes":"normalise","delete":false},
		{"field":"profile_bound","min":0,"max":9999,"bound":"clamp","plus_minus":"increment","empty":"restore_previous","leading_zeroes":"normalise","delete":false},
		{"field":"worldgen_seed","min":-2147483648,"max":2147483647,"bound":"clamp","plus_minus":"inactive","empty":"restore_previous","leading_zeroes":"keep_text","delete":false},
		{"field":"export_width","min":1,"max":1000,"bound":"clamp","plus_minus":"increment","empty":"restore_previous","leading_zeroes":"normalise","delete":false},
		{"field":"export_height","min":1,"max":1000,"bound":"clamp","plus_minus":"increment","empty":"restore_previous","leading_zeroes":"normalise","delete":false},
	]
static func field_for(name:String) -> Dictionary:
	for f in numeric_fields():
		if f["field"]==name: return f
	return {}
static func numeric_open(name:String, previous:int) -> Dictionary:
	return {"field":name,"previous":previous,"text":str(previous),"done":false,"cancelled":false,"value":previous}
static func numeric_key(s:Dictionary, key:String) -> Dictionary:
	var f:=field_for(str(s["field"]))
	if f.is_empty() or bool(s["done"]): return s
	var text:=str(s["text"])
	if key=="esc":
		s["done"]=true; s["cancelled"]=true; s["value"]=int(s["previous"]); s["text"]=str(s["previous"])
	elif key=="enter":
		if text=="":
			s["value"]=int(s["previous"])
		else:
			var v:=int(text)
			if str(f["bound"])=="clamp": v=clampi(v,int(f["min"]),int(f["max"]))
			elif v<int(f["min"]) or v>int(f["max"]): v=int(s["previous"])
			s["value"]=v
		s["done"]=true; s["text"]=str(s["value"]) if str(f["leading_zeroes"])=="normalise" else text
	elif key=="backspace":
		s["text"]=text.substr(0,maxi(0,text.length()-1))
	elif key=="delete":
		if bool(f["delete"]): s["text"]=""
	elif key=="+" or key=="-":
		if str(f["plus_minus"])=="increment":
			var v:=int(text) if text!="" else int(s["previous"])
			v+= 1 if key=="+" else -1
			s["text"]=str(clampi(v,int(f["min"]),int(f["max"])))
	elif key.length()==1 and key>="0" and key<="9":
		var cand:=text+key
		if str(f["bound"])=="reject" and int(cand)>int(f["max"]):
			pass # rejected digit, no wrap, no validation message
		else:
			s["text"]=cand
	return s
