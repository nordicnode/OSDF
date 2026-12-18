class_name TreeAnatomy
extends RefCounted
## Prompt 6.9 sole owner: multi-tile tree anatomy. Interim candidate/project-chosen/
## non-classic behind VRF-6.9-* rows; wiki O/═/⌂ trunk convention, ║ never shipped.
const CP = preload("res://scripts/cp437.gd")
# part | glyph | fg | bg | offset rule | passable ; PART_COUNT=11
const PARTS := {
 "trunk_interior":[10,"BROWN","BLACK","trunk centre column",false],
 "trunk_surface":[79,"BROWN","BLACK","ring around interior (O)",false],
 "trunk_surface_eq":[205,"BROWN","BLACK","ring N/S faces (═)",false],
 "trunk_cap":[127,"BROWN","BLACK","top trunk tile (⌂)",false],
 "thick_branch":[196,"BROWN","BLACK","adjacent trunk, upper z (─)",true],
 "branch":[172,"BROWN","BLACK","canopy z, radius<=spread (¼)",true],
 "root":[172,"BROWN","BLACK","z-1 and surface base (¼)",false],
 "twig":[59,"GREEN","BLACK","canopy edge (;)",true],
 "leaf":[5,"GREEN","BLACK","canopy, species glyph row",true],
 "sapling":[231,"GREEN","BLACK","single tile τ",true],
 "shrub":[34,"GREEN","BLACK","single tile quote, never grows",true]}
const PART_COUNT := 11
const LEAF_GLYPHS := [5,6,226,24,20,18,244,198] # ♣♠Γ↑¶↨⌠╞ counted 8
const FUNGI := ["tower-cap","nether-cap","blood thorn","goblin-cap","glumprong","tunnel tube","fungiwood","spore tree","feather tree"] # exactly 9
# spread: age class -> part -> [max radius ADMT tiles, z extent]
const SPREAD := {
 "sapling":{"trunk":[0,1],"branch":[0,0],"leaf":[0,1],"root":[0,1]},
 "young":{"trunk":[0,2],"branch":[1,1],"leaf":[1,2],"root":[1,1]},
 "mature":{"trunk":[1,3],"branch":[2,2],"leaf":[2,3],"root":[1,1]},
 "ancient":{"trunk":[1,4],"branch":[3,3],"leaf":[3,4],"root":[2,2]}}
const PRECEDENCE := {"trunk_interior":0,"trunk_surface":1,"trunk_surface_eq":1,"trunk_cap":1,"thick_branch":2,"branch":3,"root":3,"twig":4,"leaf":5,"sapling":6,"shrub":6}
# 12 biome rows verbatim printed bands [ground,shrub,sapling,speckle,tree] inclusive %
const BIOMES := {
 "tropical-forest":[[70,95],[2,8],[1,6],[0,5],[15,40]],
 "temperate-forest":[[70,95],[2,8],[1,6],[0,5],[10,35]],
 "taiga":[[60,90],[1,6],[1,5],[0,8],[10,35]],
 "grassland":[[80,100],[0,4],[0,3],[0,5],[0,8]],
 "savanna":[[60,90],[0,5],[0,3],[0,10],[0,10]],
 "shrubland":[[50,85],[5,20],[0,4],[0,10],[0,8]],
 "wetland":[[50,85],[2,10],[0,5],[0,8],[5,25]],
 "desert":[[20,60],[0,1],[0,0],[0,15],[0,0]],
 "tundra":[[30,70],[0,2],[0,1],[0,10],[0,3]],
 "glacier":[[0,20],[0,0],[0,0],[0,5],[0,0]],
 "badlands-mountain":[[10,50],[0,1],[0,1],[5,25],[0,3]],
 "cavern-floor":[[40,85],[0,5],[0,5],[0,10],[2,20]]}
# persistence: field -> [stored form, commit point, exactly-once, absence rule]
const PERSISTENCE := {
 "growth_stage":["serialised field","tick growth applied","idempotent load","no growth in absence interim"],
 "cut_branches":["serialised part set","cut tick","never resurrect","stays cut"],
 "picked_fruit":["serialised flag+tick","pick tick","never un-pick","no refruit in absence interim"],
 "roots_under_constructions":["serialised part set","construction placed","never cleared by load","persist"],
 "dead_state":["serialised field","death tick","once","persist"],
 "burning_state":["serialised field","ignition tick","once","burns out interim, parts cleared tile by tile"]}
static func glyph_for(part:String,species_leaf:int=5,state:String="living") -> Dictionary:
 if not PARTS.has(part): return {"unresolved":part} # explicit, never plausible glyph
 var r:Array=PARTS[part]; var g:int=r[0]; var fg:String=r[1]
 if part=="leaf": g=species_leaf
 if state=="dead": fg="DGRAY"
 if state=="burning": fg="LRED"
 return {"glyph":g,"fg":fg,"bg":r[2],"passable":r[4]}
static func generate(origin:Vector3i,age_class:String="mature",species_leaf:int=5,age_ticks:int=0,tree_id:int=1) -> Dictionary:
 var parts:={} # Vector3i -> part
 var sp:Dictionary=SPREAD[age_class]
 if age_class=="sapling":
  parts[origin]="sapling"; return {"id":tree_id,"origin":origin,"age_ticks":age_ticks,"parts":parts,"leaf":species_leaf}
 var tr:int=sp["trunk"][0]; var th:int=sp["trunk"][1]
 for dz in range(th):
  for dx in range(-tr,tr+1):
   for dy in range(-tr,tr+1):
    var p:=origin+Vector3i(dx,dy,dz)
    if dx==0 and dy==0: parts[p]="trunk_cap" if dz==th-1 and tr==0 else "trunk_interior"
    elif dy!=0 and dx==0: parts[p]="trunk_surface_eq"
    else: parts[p]="trunk_surface"
 var rr:int=sp["root"][0]
 for dx in range(-rr,rr+1):
  for dy in range(-rr,rr+1):
   if dx!=0 or dy!=0: parts[origin+Vector3i(dx,dy,-1)]="root"
 var br:int=sp["branch"][0]
 for dx in range(-br,br+1):
  for dy in range(-br,br+1):
   var d:=maxi(absi(dx),absi(dy))
   if d==1: parts[origin+Vector3i(dx,dy,th-1)]="thick_branch"
   elif d>=2: parts[origin+Vector3i(dx,dy,th)]="branch"
 var lr:int=sp["leaf"][0]
 for dx in range(-lr,lr+1):
  for dy in range(-lr,lr+1):
   var d:=maxi(absi(dx),absi(dy))
   var p:=origin+Vector3i(dx,dy,th+1)
   if not parts.has(p): parts[p]="twig" if d==lr else "leaf"
 parts[origin+Vector3i(0,0,th+2)]="leaf"
 return {"id":tree_id,"origin":origin,"age_ticks":age_ticks,"parts":parts,"leaf":species_leaf}
static func resolve_overlap(trees:Array) -> Dictionary:
 # tile -> {tree,part}; nearer trunk wins, tie older, then lower id; never iteration order
 var best:={}
 for t in trees:
  for pos in t["parts"]:
   var part:String=t["parts"][pos]
   var dist:=maxi(absi(pos.x-t["origin"].x),absi(pos.y-t["origin"].y))
   var cand:={"tree":t["id"],"part":part,"dist":dist,"age":t["age_ticks"],"prec":PRECEDENCE[part]}
   if not best.has(pos): best[pos]=cand; continue
   var b:Dictionary=best[pos]
   var better:=false
   if cand["dist"]!=b["dist"]: better=cand["dist"]<b["dist"]
   elif cand["age"]!=b["age"]: better=cand["age"]>b["age"]
   elif cand["prec"]!=b["prec"]: better=cand["prec"]<b["prec"]
   else: better=cand["tree"]<b["tree"]
   if better: best[pos]=cand
 return best
static func severed(tree:Dictionary,cut:Vector3i) -> Dictionary:
 # remove cut tile; ADMT 6-neighbour BFS from remaining trunk; disconnected canopy falls/despawns same tick, roots remain
 var parts:Dictionary=tree["parts"].duplicate(); parts.erase(cut)
 var seen:={}; var queue:Array=[]
 for pos in parts:
  if String(parts[pos]).begins_with("trunk"): seen[pos]=true; queue.append(pos)
 while not queue.is_empty():
  var p:Vector3i=queue.pop_back()
  for d in [Vector3i(1,0,0),Vector3i(-1,0,0),Vector3i(0,1,0),Vector3i(0,-1,0),Vector3i(0,0,1),Vector3i(0,0,-1)]:
   var n:Vector3i=p+d
   if parts.has(n) and not seen.has(n): seen[n]=true; queue.append(n)
 var fallen:={}; var kept:={}
 for pos in parts:
  if seen.has(pos) or parts[pos]=="root": kept[pos]=parts[pos]
  else: fallen[pos]=parts[pos]
 return {"kept":kept,"fallen":fallen}
static func chop_target_ok(tree:Dictionary,pos:Vector3i) -> bool:
 return pos==tree["origin"] # trunk base only interim; leaf/twig/root never fell
static func fell(tree:Dictionary) -> Dictionary:
 var logs:=0; var remain:={}
 for pos in tree["parts"]:
  var part:String=tree["parts"][pos]
  if part.begins_with("trunk") or part=="thick_branch": logs+=1
  if part=="root": remain[pos]=part
 remain[tree["origin"]]="trunk_cap" # stump interim
 return {"logs":logs,"remaining":remain}
static func view_glyph(part:String,rel_z:int,species_leaf:int=5,state:String="living") -> Dictionary:
 if rel_z!=0: return {"glyph":249,"fg":"DGRAY","bg":"BLACK","passable":true} # ∙ above/below interim
 return glyph_for(part,species_leaf,state)
static func look_name(species:String,part:String,state:String="living") -> String:
 return "%s %s (%s)" % [species,part.replace("_"," "),state]
static func validate_biome(biome:String,counts:Array,eligible:int) -> bool:
 if not BIOMES.has(biome) or eligible<=0: return false
 for i in range(5):
  var pct:=100.0*float(counts[i])/float(eligible)
  var band:Array=BIOMES[biome][i]
  if pct<float(band[0])-0.001 or pct>float(band[1])+0.001: return false
 return true
static func simulate_biome(biome:String,seed_value:int,eligible:int=10000) -> Array:
 var rng:=RandomNumberGenerator.new(); rng.seed=seed_value
 var counts:Array=[]
 for band in BIOMES[biome]:
  var pct:=rng.randf_range(float(band[0]),float(band[1]))
  counts.append(int(round(pct*eligible/100.0)))
 return counts
static func serialize(state:Dictionary) -> Dictionary: return state.duplicate(true)
static func deserialize(d:Dictionary) -> Dictionary: return d.duplicate(true)
