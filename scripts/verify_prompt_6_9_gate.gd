extends SceneTree
func _init():
 var f=0; var T=load("res://scripts/tree_anatomy.gd")
 if T.PART_COUNT!=11 or T.PARTS.size()!=11: f+=1
 if T.PARTS["trunk_interior"][0]!=10 or T.PARTS["thick_branch"][0]!=196 or T.PARTS["branch"][0]!=172 or T.PARTS["root"][0]!=172 or T.PARTS["twig"][0]!=59 or T.PARTS["sapling"][0]!=231 or T.PARTS["shrub"][0]!=34: f+=1
 if T.LEAF_GLYPHS.size()!=8 or T.FUNGI.size()!=9 or T.BIOMES.size()!=12: f+=1
 var a=T.generate(Vector3i(10,10,0),"mature",5,100,1)
 var b=T.generate(Vector3i(13,10,0),"mature",6,50,2)
 if a["parts"][Vector3i(10,10,0)]!="trunk_interior": f+=1
 if not a["parts"].values().has("root") or not a["parts"].values().has("leaf"): f+=1
 var o1=T.resolve_overlap([a,b]); var o2=T.resolve_overlap([b,a])
 if o1.size()!=o2.size(): f+=1
 for k in o1: if o1[k]["tree"]!=o2[k]["tree"] or o1[k]["part"]!=o2[k]["part"]: f+=1
 # overlap midpoint nearer a (dist1 vs2 at x=11? a origin10 b13: x=12 dist a2 b1 -> b)
 if o1.has(Vector3i(12,10,4)) and o1[Vector3i(12,10,4)]["tree"]!=2: f+=1
 var sev=T.severed(a,Vector3i(10,10,2))
 if sev["fallen"].is_empty(): f+=1
 for k in sev["kept"]: if sev["kept"][k]=="leaf": f+=1
 if T.chop_target_ok(a,Vector3i(10,10,4)): f+=1
 if not T.chop_target_ok(a,Vector3i(10,10,0)): f+=1
 var fel=T.fell(a)
 if fel["logs"]<=0: f+=1
 for k in fel["remaining"]: if fel["remaining"][k] in ["leaf","branch","twig"]: f+=1
 if T.view_glyph("leaf",1)["glyph"]!=249 or T.view_glyph("trunk_interior",-1)["glyph"]!=249: f+=1
 if T.glyph_for("leaf",5,"dead")["fg"]!="DGRAY" or T.glyph_for("leaf",5,"burning")["fg"]!="LRED": f+=1
 if not T.glyph_for("bogus").has("unresolved"): f+=1
 for biome in T.BIOMES:
  for s in range(1,21):
   if not T.validate_biome(biome,T.simulate_biome(biome,s),10000): f+=1
 if T.BIOMES["temperate-forest"][4][1]<35: f+=1 # forest not clamped ~8
 var st={"growth_stage":"mature","cut_branches":["10,12,3"],"picked_fruit":true,"roots_under_constructions":["9,9,-1"],"dead_state":false,"burning_state":false}
 if T.deserialize(T.serialize(st))!=st: f+=1
 if T.PERSISTENCE.size()!=6: f+=1
 var txt=FileAccess.get_file_as_string("res://data/init/verify_register.txt")
 for id in ["VRF-6.9-tree-spread","VRF-6.9-deadline-self-1","VRF-6.9-biome-density-temperate-forest","VRF-6.9-biome-density-cavern-floor"]:
  if txt.count("ID: "+id+"\n")!=1: f+=1
 print("PROMPT_6_9_GATE ","PASS" if f==0 else "FAIL"," PARTIAL fails=",f)
 quit(1 if f else 0)
