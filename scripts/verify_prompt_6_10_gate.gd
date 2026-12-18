extends SceneTree
const AirReveal = preload("res://scripts/air_reveal.gd")
func _init()->void:
 var fails:=0
 var chk:=func(c:bool,n:String)->void:
  if not c: fails+=1; print("FAIL ",n)
 chk.call(AirReveal.mode_for_distance(1)=="dots","plus1 dots")
 chk.call(AirReveal.mode_for_distance(2)=="stipple" and AirReveal.mode_for_distance(15)=="stipple","stipple identical 2/15")
 chk.call(AirReveal.clamp_camera_z(999,148)==163,"cap surface+15")
 chk.call(AirReveal.STIPPLE_RGB==[0,128,128],"stipple rgb")
 var dots:=0; var stip:=0; var speck:=0
 for x in 100:
  for y in 100:
   if AirReveal.dot_shown(x,y,1,7): dots+=1
   if AirReveal.stipple_shown(x,y,2,7): stip+=1
   if AirReveal.speck_shown(x,y,0,7): speck+=1
 chk.call(dots>2000 and dots<3000,"dot ~25% "+str(dots))
 chk.call(stip>4500 and stip<5500,"stipple ~50% "+str(stip))
 chk.call(speck<50,"speck ~0.1% "+str(speck))
 chk.call(AirReveal.config_line_ignored("anything"),"token line ignored")
 # L-shaped cavern closure exact
 var t:Dictionary={}
 for x in range(0,4): t["%d,0,0"%x]="open"
 for y in range(0,4): t["3,%d,0"%y]="open"
 t["0,1,0"]="wall"; t["1,1,0"]="wall"; t["2,1,0"]="wall"
 var r:=AirReveal.reveal_closure(t,Vector3i(0,0,0))
 chk.call(r.size()==10,"L cavern exact revealed "+str(r))
 # diagonal sealed corner blocked
 var t2:={"0,0,0":"open","1,0,0":"wall","0,1,0":"wall","1,1,0":"open"}
 var r2:=AirReveal.reveal_closure(t2,Vector3i(0,0,0))
 chk.call(not r2.has("1,1,0"),"sealed corner diagonal blocked "+str(r2))
 # z only via opening
 var t3:={"0,0,1":"open","0,0,0":"open"}
 chk.call(AirReveal.reveal_closure(t3,Vector3i(0,0,1)).size()==1,"no z through solid floor")
 var t4:={"0,0,1":"stair","0,0,0":"open","1,0,0":"open"}
 chk.call(AirReveal.reveal_closure(t4,Vector3i(0,0,1)).size()==3,"z via stair + closure")
 chk.call(AirReveal.ADJACENCY.size()==14,"adjacency rows")
 var reg:=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-6.10-air-dot-pattern","VRF-6.10-stipple-pattern","VRF-6.10-unrevealed-speck-density","VRF-6.10-reveal-closure"]:
  chk.call(reg.count("ID: "+id)==1,"register once "+id)
 print("PROMPT_6_10_GATE %s PARTIAL fails=%d dots=%d stip=%d speck=%d"%["PASS" if fails==0 else "FAIL",fails,dots,stip,speck])
 quit(1 if fails else 0)
