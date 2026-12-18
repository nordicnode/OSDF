class_name ColourTriples
extends RefCounted
## Prompt 5.2 sole resolver: raw colour tokens -> Prompt 5.1 sixteen slots.
## Interim unpinned/non-classic behind VRF-5.2-* rows; PARTIAL while open.
## Stores tokens/descriptors/slots only, never resolved RGB per object.
const TILE_KINDS_BASIC := ["floor","stairs","ramp","construction"]
const DESCRIPTOR_FLOOR := 136
static var _materials: Dictionary = {}
static var _descriptors: Dictionary = {} # shipped set; 0 invented rows, count in audit
static func clear_registry() -> void: _materials.clear(); _descriptors.clear()
static func register_material(name:String, display:Array, basic:Array, tile:Array=[]) -> Dictionary:
	var e := validate_triple(name, display)
	if not e.is_empty(): return {"ok":false,"error":e}
	if basic.size()!=3: return {"ok":false,"error":"load error %s: missing BASIC_COLOR"%name}
	e = validate_triple(name,basic); if not e.is_empty(): return {"ok":false,"error":e}
	if not tile.is_empty():
		e = validate_triple(name,tile); if not e.is_empty(): return {"ok":false,"error":e}
	_materials[name]={"display":display.duplicate(),"basic":basic.duplicate(),"tile":tile.duplicate()}
	return {"ok":true}
static func validate_triple(name:String,t:Array)->String:
	if t.size()!=3: return "load error %s: colour triple needs 3 fields"%name
	var fg=int(t[0]); var bg=int(t[1]); var br=int(t[2])
	if fg<0 or fg>15: return "load error %s: foreground %d outside 0-15"%[name,fg]
	if bg<0 or bg>7: return "load error %s: background %d outside 0-7, never clamped"%[name,bg]
	if br!=0 and br!=1: return "load error %s: brightness %d not in {0,1}"%[name,br]
	return ""
static func resolve_triple(t:Array)->Dictionary:
	# brightness adds exactly 8 to fg 0-7; fg already bright stays? spec fg legal 0-15, bright adds 8 only 0-7 interim
	var fg=int(t[0]); if int(t[2])==1 and fg<=7: fg+=8
	return {"fg":fg,"bg":int(t[1]),"source":"DISPLAY_COLOR"}
static func resolve_basic(t:Array)->Dictionary:
	var r:=resolve_triple(t); var fg=int(r.fg); if fg==0: fg=8
	return {"fg":fg,"bg":0,"source":"BASIC_COLOR"}
static func resolve_material(name:String,kind:String,engraved:bool=false,smoothed:bool=false)->Dictionary:
	if not _materials.has(name): return {"ok":false,"error":"load-time report: missing material/token %s, no default grey invented"%name}
	var m:Dictionary=_materials[name]
	if engraved and not (m.tile as Array).is_empty():
		var r:=resolve_triple(m.tile); r.source="TILE_COLOR"; r.ok=true; return r
	# smoothing alone switches 0 times; destroying engraving = engraved false returns here
	if kind in TILE_KINDS_BASIC:
		var r:=resolve_basic(m.basic); r.ok=true; return r
	var r:=resolve_triple(m.display); r.ok=true; return r
static func nearest_slot(rgb:Vector3i,palette:Array)->Dictionary:
	var best:=0; var bestd:=9223372036854775807
	for i in range(mini(16,palette.size())):
		var p:Vector3i=palette[i]; var d:=(rgb.x-p.x)*(rgb.x-p.x)+(rgb.y-p.y)*(rgb.y-p.y)+(rgb.z-p.z)*(rgb.z-p.z)
		if d<bestd: bestd=d; best=i # lowest index wins ties interim
	return {"fg":best,"bg":0,"distance":bestd,"source":"descriptor-nearest"}
static func resolve_descriptor(rgb:Vector3i,palette:Array)->Dictionary: return nearest_slot(rgb,palette)
static func audit_dump(palette:Array)->String:
	var lines:Array[String]=[]
	lines.append("colour audit materials=%d descriptors=%d descriptor_floor=%d invented=0 PARTIAL VRF-5.2-descriptor-set"%[_materials.size(),_descriptors.size(),DESCRIPTOR_FLOOR])
	var names:=_materials.keys(); names.sort()
	for n in names:
		lines.append("%s wall=%s floor=%s engraved=%s"%[n,str(resolve_material(n,"wall")),str(resolve_material(n,"floor")),str(resolve_material(n,"wall",true))])
	for d in _descriptors: lines.append("descriptor %s -> %s"%[d,str(nearest_slot(_descriptors[d],palette))])
	return "\n".join(lines)
static func save_form()->Dictionary:
	# tokens/slots only; no colours scheme name or RGB (install state, SP1)
	return {"materials":_materials.duplicate(true),"descriptors":_descriptors.keys()}
