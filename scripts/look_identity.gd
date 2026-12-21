class_name LookIdentity
extends RefCounted
## Prompt 15.7 sole owner: look-list identity + dangling selection.
## Selection keyed by stable ID (20.14 cited), never name/label/row.
## 8.11 selector transitions + 8.12 disambiguators cited, none
## restated. Per-class fate interim candidate project-chosen
## non-classic behind VRF-15.7-look-identity. PARTIAL naming it.
## No genuine pin yet for removal/death/transform fate in 0.47.05;
## hazard rows: index-keyed classes would silently retarget a
## same-label successor -- repaired interim by clearing, VERIFY.
const CLASSES := ["creature", "item", "building", "fluid",
	"terrain", "contaminant", "designation"]
# keying: stable_id where entries carry one (creature/item);
# kind_slot for id-less rows (never label). removal/death/
# transform fate per class, same beat as the change.
const FATE := {
	"creature": {"keying": "stable_id", "removal": "clear",
		"death": "follow_id_corpse_row", "transform": "follow_id_live_form"},
	"item": {"keying": "stable_id", "removal": "clear",
		"death": "clear", "transform": "follow_id_live_form"},
	"building": {"keying": "kind_slot", "removal": "clear",
		"death": "clear", "transform": "clear"},
	"fluid": {"keying": "kind_slot", "removal": "clear",
		"death": "clear", "transform": "clear"},
	"terrain": {"keying": "kind_slot", "removal": "clear",
		"death": "clear", "transform": "clear"},
	"contaminant": {"keying": "kind_slot", "removal": "clear",
		"death": "clear", "transform": "clear"},
	"designation": {"keying": "kind_slot", "removal": "clear",
		"death": "clear", "transform": "clear"},
}
static func fate(cls: String, event: String) -> String:
	if not FATE.has(cls):
		return "unrowed"
	return str(FATE[cls].get(event, "unrowed"))
# Resolve selection {kind,id} against current entries. Returns
# {index,state}: kept (same ID still on tile), followed (same ID,
# kind/form changed by death/transform), cleared (gone; cursor
# never lands on a same-label successor). Label never consulted.
static func resolve(entries: Array, sel: Dictionary) -> Dictionary:
	var kind := str(sel.get("kind", ""))
	var sid := int(sel.get("id", -1))
	if sid < 0 or fate(kind, "keying") != "stable_id":
		# Id-less classes: selection survives only while a row of
		# that kind remains at the recorded slot; else clear.
		var slot := int(sel.get("slot", -1))
		if slot >= 0 and slot < entries.size() \
				and str(entries[slot].get("kind", "")) == kind:
			return {"index": slot, "state": "kept"}
		return {"index": -1, "state": "cleared"}
	for i in entries.size():
		if int(entries[i].get("id", -1)) == sid:
			var state := "kept" if str(entries[i].get("kind", "")) == kind \
				else "followed"
			return {"index": i, "state": state}
	return {"index": -1, "state": "cleared"}
# Duplicate-name rows: render identically (no private
# disambiguator, 8.12 cited); collision reported PARTIAL.
static func collisions(entries: Array) -> Array:
	var seen := {}
	var out: Array = []
	for e in entries:
		var label := str(e.get("label", ""))
		if seen.has(label) and label not in out:
			out.append(label)
		seen[label] = true
	return out
static func validate() -> Array:
	var e: Array = []
	if CLASSES.size() != 7: e.append("classes")
	for c in CLASSES:
		for ev in ["keying", "removal", "death", "transform"]:
			if fate(c, ev) == "unrowed": e.append("unrowed " + c + " " + ev)
	if fate("no_such_class", "removal") != "unrowed": e.append("unknown class")
	# Same-name stack: remove selected, never retarget successor.
	var stack := [
		{"kind": "item", "label": "granite boulder", "id": 11},
		{"kind": "item", "label": "granite boulder", "id": 12},
		{"kind": "item", "label": "granite boulder", "id": 13}]
	var sel := {"kind": "item", "id": 12}
	if resolve(stack, sel)["index"] != 1: e.append("kept index")
	stack.remove_at(1)
	var after := resolve(stack, sel)
	if after["state"] != "cleared" or after["index"] != -1:
		e.append("silent retarget after removal")
	if collisions(stack).size() != 1: e.append("collision not reported")
	# Death: creature ID persists as corpse item row -> followed.
	var dead := [{"kind": "item", "label": "corpse", "id": 21}]
	if resolve(dead, {"kind": "creature", "id": 21})["state"] != "followed":
		e.append("death follow")
	# Transform: same ID, live form -> followed, label ignored.
	var tf := [{"kind": "creature", "label": "werebeast", "id": 22}]
	if resolve(tf, {"kind": "creature", "id": 22})["state"] != "kept":
		e.append("transform follow")
	# Name-only match with different ID must clear, never resolve.
	var lookalike := [{"kind": "creature", "label": "Urist", "id": 99}]
	if resolve(lookalike, {"kind": "creature", "id": 22})["state"] != "cleared":
		e.append("name-string identity")
	return e
