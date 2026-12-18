extends SceneTree
func _init() -> void:
	var fails:=0
	var chk:=func(c:bool,m:String)->void:
		if not c: fails+=1; print("FAIL ",m)
	var table:=ListNavigation.screen_table()
	chk.call(table.size()==31,"screen rows 31 got %d"%table.size())
	chk.call(ListNavigation.two_pane_table().size()==4,"two-pane counted 4")
	for row in table:
		chk.call(ListNavigation.decode(KEY_PAGEUP,"").is_empty() and ListNavigation.decode(KEY_PAGEDOWN,"").is_empty(),"PgUp/Dn inert "+str(row["screen"]))
	chk.call(ListNavigation.page_size("full_screen",20)==18,"reserve full 2")
	chk.call(ListNavigation.page_size("menu",20)==17,"reserve menu 3")
	chk.call(ListNavigation.page_size("two_pane_primary",20)==18 and ListNavigation.page_size("two_pane_secondary",20)==18,"reserve two-pane 2/2")
	chk.call(ListNavigation.page_size("typed_search",20)==17,"reserve typed 3")
	chk.call(ListNavigation.page_size("menu",2)==1,"page min 1")
	var s:={"index":0,"scroll":0}
	s=ListNavigation.apply_selector(s,ListNavigation.decode(KEY_ASTERISK,"*"),200,20,"full_screen")
	chk.call(int(s["index"])==18,"slash/asterisk page exact 18")
	s=ListNavigation.apply_selector(s,ListNavigation.decode(KEY_SLASH,"/"),200,20,"full_screen")
	chk.call(int(s["index"])==0,"page up exact")
	# clamp both ends, no wrap
	s=ListNavigation.apply_selector({"index":0,"scroll":0},ListNavigation.decode(KEY_UP,""),5,20,"full_screen")
	chk.call(int(s["index"])==0,"clamp top")
	s=ListNavigation.apply_selector({"index":4,"scroll":0},ListNavigation.decode(KEY_DOWN,""),5,20,"full_screen")
	chk.call(int(s["index"])==4,"clamp bottom")
	# two-pane: secondary paging 200 rows leaves primary untouched; -/+ secondary only
	var tp:={"primary_index":3,"primary_scroll":0,"secondary_index":0,"secondary_scroll":0}
	tp=ListNavigation.apply_two_pane(tp,KEY_ASTERISK,"*",10,200,20,"military")
	chk.call(int(tp["primary_index"])==3 and int(tp["secondary_index"])==18,"secondary page primary untouched")
	tp=ListNavigation.apply_two_pane(tp,KEY_MINUS,"-",10,200,20,"military")
	chk.call(int(tp["primary_index"])==3 and int(tp["secondary_index"])==17,"minus secondary only")
	tp=ListNavigation.apply_two_pane(tp,KEY_DOWN,"",10,200,20,"military")
	chk.call(int(tp["primary_index"])==4 and int(tp["secondary_index"])==17,"primary retain military")
	var st:={"primary_index":0,"secondary_index":50,"secondary_scroll":40}
	st=ListNavigation.apply_two_pane(st,KEY_DOWN,"",10,200,20,"stocks")
	chk.call(int(st["secondary_index"])==0,"stocks reset secondary interim")
	chk.call(ListNavigation.retain_after_removal(9,5)==4,"retention clamp nearest")
	chk.call(ListNavigation.retain_after_removal(0,0)==0,"empty retention")
	chk.call(ListNavigation.lifetime_table().size()==4 and ListNavigation.not_in_save().size()==6,"lifetime/not-in-save")
	chk.call(MenuSystem.decode_list_nav(KEY_PAGEUP,"").is_empty(),"menu PgUp inert")
	var frame:={"id":"units","list_index":0,"scroll_offset":0,"page_size":20}
	MenuSystem.step_list(frame,1,true,200,20)
	chk.call(int(frame["list_index"])==18,"live step page formula")
	var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
	for id in ["VRF-8.3-pgup-pgdn-screens","VRF-8.3-page-reserve-full-screen","VRF-8.3-page-reserve-menu","VRF-8.3-page-reserve-two-pane-primary","VRF-8.3-page-reserve-two-pane-secondary","VRF-8.3-page-reserve-typed-search","VRF-8.3-seed-verify-1","VRF-8.3-seed-verify-2","VRF-8.3-deadline-self-1","VRF-8.3-two-pane-enumeration"]:
		chk.call(reg.count("ID: "+id)==1,"register once "+id)
	print("PROMPT_8_3_GATE ","PASS" if fails==0 else "FAIL"," PARTIAL fails=",fails," screens=",table.size())
	quit(1 if fails else 0)
