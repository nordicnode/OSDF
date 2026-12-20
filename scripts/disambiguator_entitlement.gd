extends RefCounted
## Prompt 8.12 owner PARTIAL: disambiguator
## entitlement. Successor to implemented
## 8.9 (name forms, clip order, shown
## disambiguator cited, never restated);
## 68.11 alias disclosure, 17.6 widths,
## 8.10/8.11 hosts, 6.14 fixture cited.
## Genuine pins: evidenced name form is
## "<Name>, <profession/title>" on unit
## list (capture 53), profession placement
## varies by surface (reports), no capture
## shows truncation or any disambiguator
## for colliding names. Entitlement,
## fallback, stability, discovery:
## unobservable, interim, never classic.
const VERIFY_ROWS := [
	"VRF-8.9-disambiguator-entitlement",
	"VRF-8.12-disambiguator-stability"]
const LABEL := "candidate interim project-chosen non-classic"
const CLASSES := ["citizen", "noble",
	"visitor", "alias_hidden", "animal",
	"historical"]
const SURFACES := ["unit_list", "look",
	"report", "legends"]
# Component trial order: entitled fields
# only, per surface. Hidden fields (true
# identity, undiscovered profession/title,
# secret name form) are never listed.
const ORDER := {
	"unit_list": ["profession", "title",
		"nickname"],
	"look": ["profession", "title",
		"nickname"],
	"report": ["profession", "title"],
	"legends": ["title", "profession"]}
const GENUINE := {
	"unit_list_form": "<Name>, <profession/title>",
	"profession_placement_varies": true,
	"truncation_evidenced": false,
	"disambiguator_evidenced": false,
	"collision_capture": false}

static func table_row(unit_class: String,
		surface: String) -> Dictionary:
	if unit_class not in CLASSES \
			or surface not in SURFACES:
		return {"ok": false,
			"error": "unknown class or surface refused"}
	var order: Array = ORDER[surface]
	if unit_class == "alias_hidden":
		order = []
	return {"ok": true, "class": unit_class,
		"surface": surface,
		"knowledge_state": "fields already entitled on this surface for this unit now; entitlement elsewhere or after future discovery does not count",
		"components": order,
		"fallback": "identical rows plus PARTIAL naming the collision; never hidden field, synthetic index, or widened clip into unentitled text",
		"ordering": "sort keys entitled fields only; ties keep printed stable order, never true identity; selection acts on selected row, ambiguity visible",
		"stability": "sticky per stable ID while collision persists; rename/title gain/death of a collider never swaps forms; historical report/legends text keeps mint-time form",
		"discovery": "newly entitled field usable from that moment only, never back-dated; save/load preserves entitlement exactly",
		"verify": VERIFY_ROWS, "label": LABEL}

static func census() -> Array:
	var out := []
	for c in CLASSES:
		for s in SURFACES:
			out.append(table_row(c, s))
	return out

# rows: [{id, clipped, entitled:{f:v}}].
# Hidden attributes are not accepted as
# input at all, so cannot leak. Returns
# rendered forms + PARTIAL collisions.
static func resolve(surface: String,
		rows: Array) -> Dictionary:
	if surface not in SURFACES:
		return {"ok": false,
			"error": "unknown surface refused"}
	var order: Array = ORDER[surface]
	var groups := {}
	for r in rows:
		var key := String(r.get("clipped", ""))
		if not groups.has(key):
			groups[key] = []
		groups[key].append(r)
	var rendered := {}
	var collisions := []
	for key in groups:
		var grp: Array = groups[key]
		if grp.size() == 1:
			rendered[grp[0]["id"]] = key
			continue
		var done := false
		for field in order:
			var vals := {}
			var all_have := true
			for r in grp:
				var ent: Dictionary = r.get(
					"entitled", {})
				if not ent.has(field):
					all_have = false
					break
				vals[String(ent[field])] = true
			if all_have and vals.size() == grp.size():
				for r in grp:
					rendered[r["id"]] = key \
						+ ", " + String(
						r["entitled"][field])
				done = true
				break
		if not done:
			for r in grp:
				rendered[r["id"]] = key
			collisions.append(key)
	return {"ok": true, "rendered": rendered,
		"partial": not collisions.is_empty(),
		"collisions": collisions,
		"verify": VERIFY_ROWS, "label": LABEL}
