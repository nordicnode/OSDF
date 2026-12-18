extends SceneTree
func _init():
 var M=load("res://scripts/title_cell_map.gd"); var f=0
 var ck=func(c,n):
  if not c: printerr("FAIL ",n)
  return 0 if c else 1
 f+=ck.call(M.offset(200,75)==Vector2i(60,25),"offset1600x900grid")
 f+=ck.call(M.click_to_map(Vector2i(60,25),200,75)==Vector2i.ZERO,"click offset")
 f+=ck.call(M.click_to_map(Vector2i(0,0),200,75)==Vector2i(-1,-1),"padding inert")
 var t=M.title_cells(["Create New World!","Design New World With Advanced Parameters","Start Playing","Object Testing Arena","About","Quit"],0)
 f+=ck.call(t[0].col==34 and t[0].row==2 and t[1].col==33 and t[2].row==7 and t[7].row==17,"title cells")
 f+=ck.call(M.about_cells()[0].text.begins_with("[About"),"about placeholder")
 f+=ck.call(M.esc_title()=="inert" and M.quit().begins_with("exit"),"quit esc")
 var rows=M.world_rows([{"name":"region10","valid_world":true},{"name":"region2","valid_world":true,"active":true},{"name":"garbage"},{"name":"region3","looks_world":true},{"name":"region4","valid_world":true,"unreadable":true}])
 f+=ck.call(rows.size()==3 and rows[0].full_name=="region2" and rows[0].marker=="*" and rows[1].class=="corrupt" and not rows[1].loadable,"world order/class")
 var twin=M.world_rows([{"name":"region1-aaaaaaaaaaaaaaaaaaaaX","valid_world":true,"commit_tick":5},{"name":"region1-aaaaaaaaaaaaaaaaaaaaY","valid_world":true,"commit_tick":5}])
 f+=ck.call(twin[0].name!=twin[1].name,"suffix twins distinguishable")
 f+=ck.call(M.empty_cells()[1].text=="No saved worlds.","empty")
 f+=ck.call(M.mode_rows(false).size()==2 and M.continue_target().contains("never_mtime"),"mode/continue")
 var reg=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["title-text","version-form","title-geometry","about-text-layout","quit-esc","world-list-form","world-order-empty","mode-choice","world-list-truncation","world-list-date-order","world-order","title-anchor","world-list-folders"]:
  f+=ck.call(reg.count("ID: VRF-10.4-"+id+"\n")==1,"reg "+id)
 print("PROMPT_10_4_GATE ","PASS" if f==0 else "FAIL"," PARTIAL carried=315 discharged=0 fails=",f)
 quit(0 if f==0 else 1)
