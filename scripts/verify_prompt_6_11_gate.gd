extends SceneTree
const S=preload("res://scripts/cell_geometry_supersession.gd")
func _init()->void:
 var fails:=[0]
 var chk:=func(c:bool,n:String)->void:
  if not c: fails[0]+=1; print("FAIL ",n)
 chk.call(FortressLayoutTable.BASE_CELL_WIDTH_PX==8 and FortressLayoutTable.BASE_CELL_HEIGHT_PX==12,"rect 8x12")
 chk.call(not FortressLayoutTable.is_valid_cell_px(16,16),"square invalid")
 for res in [[1600,900],[640,300],[1366,768]]:
  var g:Dictionary=S.identity(res[0],res[1],0)
  print("GEOM ",res," ",g)
  var tc:=int(g.get("total_cols",0)); var tr:=int(g.get("total_rows",0))
  chk.call(tc==res[0]/8 and tr==res[1]/12,"floor identity "+str(res))
  var mr:Rect2i=g["map_rect"]; var nr:Rect2i=g["menu_rect"]; var mm:Rect2i=g["minimap_rect"]
  chk.call(mr.size.x+nr.size.x+mm.size.x+4==tc,"map+menu+minimap+dividers=total "+str(res))
  chk.call(int(g.get("header_rows",0))+int(g.get("map_rows",0))+int(g.get("announcement_rows",0))+1==tr,"header+map+ann+frame=rows "+str(res))
  chk.call(int(g.get("leftover_px_w",-1))==res[0]-tc*8,"leftover x black "+str(res))
 for a in 5: chk.call(S.announcement_rows(a)==0,"ann reserved rows 0 arr "+str(a))
 var dense:=false
 for b in BiomeTable.EMBARK_BIOMES:
  if int(b.get("tree_density_band",[0,0])[1])>8: dense=true
 chk.call(dense,"tree density exceeds 8 no clamp")
 var main_src:=FileAccess.get_file_as_string("res://scripts/main.gd")
 chk.call(not main_src.contains('hk == "G"') and not main_src.contains("_load_acceptance_scene"),"debug key deleted")
 chk.call(main_src.contains("KEY_F10") and main_src.contains("KEY_F12") and not main_src.contains("KEY_F9"),"F10/F12 exact zoom keys F9 absent")
 var save_src:=FileAccess.get_file_as_string("res://scripts/world_save_store.gd")
 chk.call(not save_src.contains("zoom_step") and not save_src.contains("cell_w"),"no geometry in save")
 chk.call(str(S.ZOOM_LIFETIME["lifetime"])=="session","zoom session lifetime")
 var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-6.11-geometry-claim","VRF-6.11-zoom-lifetime","VRF-6.11-ratio-band"]:
  chk.call(reg.count("ID: "+id)==1,"register once "+id)
 print("PROMPT_6_11_GATE %s PARTIAL fails=%d"%(["PASS" if fails[0]==0 else "FAIL",fails[0]]))
 quit(1 if fails[0] else 0)
