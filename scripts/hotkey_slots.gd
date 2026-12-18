class_name HotkeySlots
extends RefCounted
## Prompt 7.2 sole owner: 16 recenter slots scope/stored form/fate.
## PINNED ref42 (42-hot-keys.png): rows Hotkey N | None | F-key, set row
## Gate | Zoom | F1, Shift+F1..Shift+F8 labels, footer n/z/ESC (7.5).
## PINNED ref54: follow exists - "Set Follow Hotkey (F1 etc.): None".
## PINNED interface.txt D_HOT_KEYS=H, D_HOTKEY1..16=F1..F8,Shift+F1..F8,
## D_HOTKEY_CHANGE_NAME=n, D_HOTKEY_ZOOM=z.
## Candidate defaults Wagon/Unnamed contradicted for unnamed display by
## ref42; fresh-embark F1 name/position stays VRF-7.2-default-names PARTIAL.
const SLOT_COUNT := 16
const STATE_EMPTY := "empty"
const STATE_SET := "set"
const STATE_INVALIDATED := "invalidated"
const MODE_NONE := "none"
const MODE_ZOOM := "zoom"
const MODE_FOLLOW := "follow"
static func key_label(slot:int)->String:
	return ("F%d"%(slot+1)) if slot<8 else ("Shift+F%d"%(slot-7))
static func default_name(slot:int)->String: return "Hotkey %d"%(slot+1)
static func empty_slot(slot:int,site_id:int=0)->Dictionary:
	return {"name":default_name(slot),"x":0,"y":0,"z":0,"is_set":false,"state":STATE_EMPTY,"mode":MODE_NONE,"site_id":site_id,"follow_unit_id":0}
static func fresh_slots(site_id:int,wagon:Vector3i)->Array:
	var a:Array=[]
	for i in SLOT_COUNT: a.append(empty_slot(i,site_id))
	# Interim F1=wagon view origin; name pinned unnamed form, PARTIAL row.
	a[0]={"name":default_name(0),"x":wagon.x,"y":wagon.y,"z":wagon.z,"is_set":true,"state":STATE_SET,"mode":MODE_ZOOM,"site_id":site_id,"follow_unit_id":0}
	return a
static func printed_table()->Array:
	var rows:Array=[]
	for i in SLOT_COUNT:
		rows.append({"slot":i+1,"key":key_label(i),"default_name":default_name(i),"mode":"Zoom (F1 interim wagon)" if i==0 else "None","press_unnamed":"no-op interim VRF-7.2-unnamed-press"})
	return rows
## Fate tuple interim VRF-7.2-hotkey-scope: preserve save/load/retire-store/
## unretire-inherit/abandon-store; reset reclaim/new-fortress; adventure/
## legends neither read nor write (empty view, input untouched).
static func apply_transition(slots:Array,transition:String,site_id:int,wagon:Vector3i)->Array:
	match transition:
		"reclaim","new_fortress": return fresh_slots(site_id,wagon)
		"adventure","legends":
			var e:Array=[]
			for i in SLOT_COUNT: e.append(empty_slot(i,site_id))
			return e
		_: return slots.duplicate(true)
static func validate(slots:Array,site_id:int,width:int,height:int,max_z:int)->Array:
	var out:Array=slots.duplicate(true)
	for i in out.size():
		var s:Dictionary=out[i]
		if int(s.get("site_id",0))!=0 and int(s.get("site_id",0))!=site_id:
			s["state"]=STATE_INVALIDATED; s["is_set"]=false
		elif bool(s.get("is_set",false)) and (int(s.x)<0 or int(s.y)<0 or int(s.z)<0 or int(s.x)>=width or int(s.y)>=height or int(s.z)>max_z):
			s["state"]=STATE_INVALIDATED; s["is_set"]=false # never clamp-and-reveal
		out[i]=s
	return out
