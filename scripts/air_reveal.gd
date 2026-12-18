class_name AirReveal
extends RefCounted
## Prompt 6.10 sole owner: classic air view + reveal adjacency/closure.
## Captured 0.47.05: +1 sparse normal-colour dots; +2..+15 uniform dark-cyan
## stipple RGB 0,128,128 black identical; camera cap surface+15; unrevealed
## ~99.9% black sparse grey specks. No preview-count token exists in classic:
## nothing parsed/defaulted/ranged; unknown config lines ignored.
## Patterns interim candidate/project-chosen/non-classic:
## [VRF-6.10-air-dot-pattern] +1 dot glyph 250/1000 eligible
## [VRF-6.10-stipple-pattern] stipple 500/1000 every distance 2..15
## [VRF-6.10-unrevealed-speck-density] specks 1/1000
## [VRF-6.10-reveal-closure] least fixed point interim
const DOT_PERMILLE := 250
const STIPPLE_PERMILLE := 500
const SPECK_PERMILLE := 1
const CAMERA_CAP_ABOVE_SURFACE := 15
const STIPPLE_RGB := [0, 128, 128]
# Adjacency table interim rows (unpinned knowledge-class):
# id, geometry, reveals
const ADJACENCY := [
 ["adj-8n","8-neighbour incl diagonals same z through open",true],
 ["adj-diag-sealed-corner","diagonal through sealed corner (both orthogonals solid)",false],
 ["adj-z-stair","z+-1 via stair",true],["adj-z-ramp","z+-1 via ramp",true],
 ["adj-z-channel","z-1 via channel/open",true],["adj-z-grate","z+-1 via grate",true],
 ["adj-z-fortification","z+-1 via fortification",false],
 ["adj-z-construction-floor","z+-1 via solid construction floor",false],
 ["adj-down-stair","down-stair reveals below not above-through-solid",true],
 ["adj-up-stair","up-stair reveals above not below-through-solid",true],
 ["adj-embark-surface","embark surface pre-revealed",true],
 ["adj-sky","sky above surface pre-revealed air",true],
 ["adj-mountain-outermost","mountain outermost tile pre-revealed",true],
 ["adj-solid-floor","z change through solid floor",false],
]
static func camera_cap(surface_z:int)->int: return surface_z+CAMERA_CAP_ABOVE_SURFACE
static func clamp_camera_z(z:int,surface_z:int)->int: return mini(z,camera_cap(surface_z))
static func mode_for_distance(d:int)->String:
 if d<=0: return "current"
 if d==1: return "dots"
 return "stipple" # 2..15 identical; >15 unreachable by cap
static func hash_permille(x:int,y:int,z:int,seed:int)->int:
 var h:int=(x*374761393+y*668265263+z*2147483647+seed*974634)%1000
 return h if h>=0 else h+1000
static func dot_shown(x:int,y:int,z:int,seed:int)->bool: return hash_permille(x,y,z,seed)<DOT_PERMILLE
static func stipple_shown(x:int,y:int,z:int,seed:int)->bool: return hash_permille(x,y,z,seed)<STIPPLE_PERMILLE
static func speck_shown(x:int,y:int,z:int,seed:int)->bool: return hash_permille(x,y,z,seed)<SPECK_PERMILLE
static func config_line_ignored(line:String)->bool:
 # Any unknown line incl struck token name: ignored, zero behaviour change.
 return true
## Reveal closure: tiles dict key "x,y,z" -> class string:
## open/wall/stair/ramp/channel/grate/fortification/floor/solid
## Start dug/opened tile; least fixed point: reveal 8-neighbours of revealed
## open tiles (diagonal blocked if both orthogonal neighbours solid/wall),
## z via opening classes only. Order-independent by construction (iterate to fixpoint).
static func reveal_closure(tiles:Dictionary,start:Vector3i)->Array:
 var revealed:Dictionary={}
 var start_key:=_k(start)
 if not tiles.has(start_key): return []
 revealed[start_key]=true
 var changed:=true
 while changed:
  changed=false
  for key in revealed.keys():
   var p:=_p(key)
   var cls:String=str(tiles.get(key,"solid"))
   if cls in ["open","stair","ramp","channel","grate"]:
    for dx in [-1,0,1]:
     for dy in [-1,0,1]:
      if dx==0 and dy==0: continue
      var n:=Vector3i(p.x+dx,p.y+dy,p.z); var nk:=_k(n)
      if not tiles.has(nk) or revealed.has(nk): continue
      if dx!=0 and dy!=0:
       var a:String=str(tiles.get(_k(Vector3i(p.x+dx,p.y,p.z)),"solid"))
       var b:String=str(tiles.get(_k(Vector3i(p.x,p.y+dy,p.z)),"solid"))
       if a in ["solid","wall","floor"] and b in ["solid","wall","floor"]: continue
      revealed[nk]=true; changed=true
    # z via opening classes
    for dz in [-1,1]:
     var n2:=Vector3i(p.x,p.y,p.z+dz); var nk2:=_k(n2)
     if tiles.has(nk2) and not revealed.has(nk2) and cls in ["stair","ramp","channel","grate"]:
      revealed[nk2]=true; changed=true
 var out:Array=revealed.keys(); out.sort(); return out
static func _k(p:Vector3i)->String: return "%d,%d,%d"%[p.x,p.y,p.z]
static func _p(s:String)->Vector3i:
 var a:=s.split(","); return Vector3i(int(a[0]),int(a[1]),int(a[2]))
