class_name LookMode
extends RefCounted
## Prompt 15 sole owner: look (k) cursor metric + tile query + Enter routing.
## Exact DF: interface.txt [BIND:D_LOOK][KEY:k], CURSOR_* numpad 1-9 (diagonals
## 7/9/1/3), CURSOR_UP_Z '<' / DOWN_Z '>'; ref 25 panel: selected line blue,
## Inside/Light/Above Ground row, ESC: Done +-*/: Scroll. 15.2 owns panel
## strings/browsing; none restated differently here.
const MOVEMENT := {
 "CURSOR_UP": [0,-1], "CURSOR_DOWN": [0,1], "CURSOR_LEFT": [-1,0], "CURSOR_RIGHT": [1,0],
 "CURSOR_UPLEFT": [-1,-1], "CURSOR_UPRIGHT": [1,-1],
 "CURSOR_DOWNLEFT": [-1,1], "CURSOR_DOWNRIGHT": [1,1]}
const Z_KEYS := {"CURSOR_UP_Z": 1, "CURSOR_DOWN_Z": -1}
static func move_cursor(pos: Vector3i, bind: String, w: int, h: int, depth: int) -> Vector3i:
	if MOVEMENT.has(bind):
		var d: Array = MOVEMENT[bind]
		return Vector3i(clampi(pos.x+int(d[0]),0,w-1), clampi(pos.y+int(d[1]),0,h-1), pos.z)
	if Z_KEYS.has(bind):
		return Vector3i(pos.x, pos.y, clampi(pos.z+int(Z_KEYS[bind]),0,depth-1))
	return pos
static func tab_toggle(pos: Vector3i) -> Vector3i:
	return pos # a-C3: arrangement toggle keeps cursor world coordinate
## Authoritative query: renderer describe_tile_for_look (hidden restriction,
## occupants, fluid, contaminants, designations, engraving headline).
static func entries(sim, renderer, x: int, y: int, z: int) -> Array:
	var info: Dictionary = renderer.describe_tile_for_look(sim, x, y, z, false)
	var out: Array = []
	if not bool(info.get("valid", false)):
		return [{"kind":"terrain","label":"Out of bounds","id":-1}]
	if bool(info.get("hidden", false)):
		return [{"kind":"terrain","label":"Unexplored","id":-1}]
	for ci in info.get("creatures_info", []):
		out.append({"kind":"creature","label":str(ci.get("name","")),"id":int(ci.get("id",-1))})
	for it in info.get("items_info", []):
		out.append({"kind":"item","label":str(it.get("label","")),"id":int(it.get("id",-1))})
	for bl in info.get("building_labels", []):
		out.append({"kind":"building","label":str(bl),"id":-1})
	var rec: Dictionary = info.get("record", {})
	if int(rec.get("fluid_depth",0)) > 0:
		out.append({"kind":"fluid","label":"%s [%d/7]" % [str(rec.get("fluid_name","")), int(rec["fluid_depth"])],"id":-1})
	out.append({"kind":"terrain","label":str(info.get("headline","")),"id":-1})
	for cl in info.get("contaminant_labels", []):
		out.append({"kind":"contaminant","label":str(cl),"id":-1})
	if str(rec.get("designation_names","None")) != "None":
		out.append({"kind":"designation","label":"Desig: %s (P%d)" % [str(rec["designation_names"]), int(rec.get("designation_priority",4))],"id":-1})
	return out
static func detail_target(entry: Dictionary) -> Dictionary:
	# Enter drills into live entity page; terrain/fluid/contaminant have none.
	if str(entry.get("kind","")) in ["creature","item","building"]:
		return {"open": true, "kind": str(entry["kind"]), "id": int(entry.get("id",-1)), "label": str(entry.get("label",""))}
	return {"open": false, "kind": str(entry.get("kind","")), "id": -1, "label": str(entry.get("label",""))}
static func persist(pos: Vector3i, sel: int) -> Dictionary:
	return {"cursor_x":pos.x,"cursor_y":pos.y,"cursor_z":pos.z,"list_index":sel}
static func restore(d: Dictionary, w: int, h: int, depth: int) -> Dictionary:
	return {"pos": Vector3i(clampi(int(d.get("cursor_x",0)),0,w-1),clampi(int(d.get("cursor_y",0)),0,h-1),clampi(int(d.get("cursor_z",0)),0,depth-1)), "list_index": maxi(0,int(d.get("list_index",0)))}
static func validate() -> Array:
	var e: Array = []
	if MOVEMENT.size() != 8: e.append("movement rows")
	for k in MOVEMENT:
		var d: Array = MOVEMENT[k]
		if absi(int(d[0])) > 1 or absi(int(d[1])) > 1: e.append("step "+k)
	return e
