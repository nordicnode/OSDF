extends SceneTree
const ColourCensus=preload("res://scripts/colour_census.gd")
func _init():
 var f=0; var a=ColourCensus.anchor()
 if a.size()!=16: f+=1
 for p in a: if p.rgb.has(-1): f+=1
 # five spot colours
 var spot={"BLACK":[0,0,0],"CYAN":[0,128,128],"LGRAY":[192,192,192],"YELLOW":[255,255,0],"WHITE":[255,255,255]}
 for p in a: if spot.has(p.name) and p.rgb!=spot[p.name]: f+=1
 var img=Image.create(4,2,false,Image.FORMAT_RGB8)
 img.fill(Color(0,0,0)); img.set_pixel(0,0,Color(1,1,0)); img.set_pixel(1,0,Color(0.5,0.5,0.5))
 var c=ColourCensus.census_image(img,a)
 if c.distinct!=3 or c.off_palette.size()!=0: f+=1 # 128,128,128 is DGRAY actually
 print("census ",c)
 var hits=ColourCensus.black_fg_scan([{"x":1,"y":2,"fg_name":"BLACK","text":"X"},{"x":3,"y":2,"fg_name":"WHITE","text":"Y"}])
 if hits.size()!=1: f+=1
 var alt=[]; for p in a: alt.append({"name":p.name,"rgb":[255-p.rgb[0],255-p.rgb[1],255-p.rgb[2]]})
 var m=ColourCensus.alternate_map(alt); if m.size()<16: f+=1
 var reg=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-5.4-carried-verify-1","VRF-5.4-carried-verify-2","VRF-5.4-carried-verify-3"]:
  if reg.count(id)!=1: f+=1
 print("PROMPT_5_4_GATE ", "FAIL" if f else "PASS PARTIAL", " fails=", f)
