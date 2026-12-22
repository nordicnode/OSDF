class_name ListNavigation
extends RefCounted
## Prompt 8.3 sole owner: list-navigation semantics as per-screen data.
## Pinned quoted 0.47.05 interface.txt: STANDARDSCROLL_UP/DOWN Up/Down,
## STANDARDSCROLL_PAGEUP/PAGEDOWN Page Up/Page Down, SECONDSCROLL_UP '-',
## SECONDSCROLL_DOWN '+', SECONDSCROLL_PAGEUP '/', SECONDSCROLL_PAGEDOWN '*',
## CHANGETAB Tab, LEAVESCREEN Esc. Interface.txt names no screen for PgUp/PgDn,
## so spec interim stands: PgUp/PgDn page on 0 screens [VRF-8.3-pgup-pgdn-screens].
## Reserves/wrap/retention/lifetime candidate project-chosen non-classic behind VRF rows.
const RESERVES := {"full_screen":2,"menu":3,"two_pane_primary":2,"two_pane_secondary":2,"typed_search":3}
const PRIMARY_KEYS := "Up/Down"
const SECONDARY_KEYS := "-/+ step, //* page"
const PAGE_KEYS := "//* (PgUp/PgDn inert interim)"
const LIST_SCREENS := ["build_root","build_workshops","build_furnaces","build_furniture","build_constructions","stockpile_settings","notes_routes","notes_route_edit","view_units","building_items","units","unit_thoughts","jobs","manager_orders","reports","reports_detail","hotkeys","announcements","legends","military","squads","burrows","rooms","locations","options","options_music","options_keybindings","embark","help","stocks","stone","trade"]
const FULLSCREEN := ["stockpile_settings","units","unit_thoughts","jobs","manager_orders","reports","reports_detail","announcements","legends","military","rooms","locations","options","options_music","options_keybindings","embark","help","stocks","stone","trade"]
const TWO_PANE := ["stocks","stone","trade","military"]
static func family_for(screen:String, secondary:=false) -> String:
	if screen in TWO_PANE: return "two_pane_secondary" if secondary else "two_pane_primary"
	return "full_screen" if screen in FULLSCREEN else "menu"
static func page_size(family:String, visible_rows:int) -> int:
	return maxi(1, visible_rows - int(RESERVES.get(family,2)))
static func screen_table() -> Array:
	var out:Array=[]
	for s in LIST_SCREENS:
		out.append({"screen":s,"family":family_for(s),"primary_keys":PRIMARY_KEYS,"secondary_keys":SECONDARY_KEYS if s in TWO_PANE else "none","page_keys":PAGE_KEYS,"page_size":"max(1,visible_rows-%d)"%int(RESERVES[family_for(s)]),"wrap_clamp":"clamp VERIFY","typed_search":"no VERIFY","category_keys":"Left/Right VERIFY" if s in ["units","stocks","stone"] else "none VERIFY","tab":"mode/type VERIFY" if s in ["stocks","stone","military"] else "none VERIFY","leave":"Esc","space_leave":false})
	return out
static func two_pane_table() -> Array:
	return [
	 {"screen":"stocks","primary":"category","secondary":"items in category","reset_retain":"reset secondary 0 VERIFY","owner":"status/stocks"},
	 {"screen":"stone","primary":"stone list","secondary":"Economic/Other type column","reset_retain":"retain clamped VERIFY","owner":"status/stone"},
	 {"screen":"trade","primary":"goods list","secondary":"quantity/partner list","reset_retain":"retain clamped VERIFY","owner":"trade"},
	 {"screen":"military","primary":"squads/positions","secondary":"candidates","reset_retain":"retain clamped VERIFY","owner":"military"}]
static func decode(kc:int, hk:String, secondary:=false) -> Dictionary:
	if kc==KEY_PAGEUP or kc==KEY_PAGEDOWN: return {} # interim 0 screens
	if secondary:
		if hk=="-" or kc==KEY_KP_SUBTRACT: return {"dir":-1,"page":false,"target":"secondary"}
		if hk=="+" or hk=="=" or kc==KEY_KP_ADD: return {"dir":1,"page":false,"target":"secondary"}
		if hk=="/" or kc==KEY_KP_DIVIDE: return {"dir":-1,"page":true,"target":"secondary"}
		if hk=="*" or kc==KEY_KP_MULTIPLY: return {"dir":1,"page":true,"target":"secondary"}
		return {}
	if kc==KEY_UP or kc==KEY_KP_8: return {"dir":-1,"page":false,"target":"primary"}
	if kc==KEY_DOWN or kc==KEY_KP_2: return {"dir":1,"page":false,"target":"primary"}
	# Single-list screens: classic - + / * operate the sole selector (existing 8.2).
	if hk=="-" or kc==KEY_KP_SUBTRACT: return {"dir":-1,"page":false,"target":"primary"}
	if hk=="+" or hk=="=" or kc==KEY_KP_ADD: return {"dir":1,"page":false,"target":"primary"}
	if hk=="/" or kc==KEY_KP_DIVIDE: return {"dir":-1,"page":true,"target":"primary"}
	if hk=="*" or kc==KEY_KP_MULTIPLY: return {"dir":1,"page":true,"target":"primary"}
	return {}
static func apply_selector(state:Dictionary, nav:Dictionary, count:int, visible_rows:int, family:String) -> Dictionary:
	var s:=state.duplicate()
	if count<=0 or nav.is_empty(): s["index"]=0; s["scroll"]=0; return s
	var step:int=(page_size(family,visible_rows) if bool(nav.get("page",false)) else 1)*int(nav.get("dir",0))
	s["index"]=clampi(int(s.get("index",0))+step,0,count-1) # clamp interim, never wrap
	var vis:=maxi(1,visible_rows); var off:=int(s.get("scroll",0))
	if int(s["index"])<off: off=int(s["index"])
	elif int(s["index"])>=off+vis: off=int(s["index"])-vis+1
	s["scroll"]=clampi(off,0,maxi(0,count-vis)); return s
static func apply_two_pane(state:Dictionary, kc:int, hk:String, primary_count:int, secondary_count:int, visible_rows:int, screen:String) -> Dictionary:
	var s:=state.duplicate()
	var sec:=decode(kc,hk,true)
	if not sec.is_empty():
		var r:=apply_selector({"index":int(s.get("secondary_index",0)),"scroll":int(s.get("secondary_scroll",0))},sec,secondary_count,visible_rows,family_for(screen,true))
		s["secondary_index"]=r["index"]; s["secondary_scroll"]=r["scroll"]; return s
	var pri:=decode(kc,hk,false)
	# - + / * belong to secondary on two-pane screens; only arrows move primary.
	if kc!=KEY_UP and kc!=KEY_DOWN and kc!=KEY_KP_8 and kc!=KEY_KP_2: return s
	var r2:=apply_selector({"index":int(s.get("primary_index",0)),"scroll":int(s.get("primary_scroll",0))},pri,primary_count,visible_rows,family_for(screen))
	s["primary_index"]=r2["index"]; s["primary_scroll"]=r2["scroll"]
	if screen=="stocks": s["secondary_index"]=0; s["secondary_scroll"]=0
	else: s["secondary_index"]=clampi(int(s.get("secondary_index",0)),0,maxi(0,secondary_count-1))
	return s
static func retain_after_removal(index:int, count_after:int) -> int:
	return 0 if count_after<=0 else clampi(index,0,count_after-1)
static func lifetime_table() -> Array:
	return [
	 {"state":"selector position","lifetime":"session per screen class VERIFY","reset":"new session/mode end"},
	 {"state":"scroll offset","lifetime":"session per screen class VERIFY","reset":"new session/mode end"},
	 {"state":"search text","lifetime":"screen visit VERIFY","reset":"leave screen"},
	 {"state":"secondary selector","lifetime":"session per screen class VERIFY","reset":"new session/mode end"}]
static func not_in_save() -> Array:
	return ["selector position","secondary selector position","scroll offset","search text","list page","category tab focus"]
