class_name AnnouncementTemplates
extends RefCounted
## Prompt 12.22 sole owner: announcement slot grammar + interim template table.
## Every string candidate interim, project-chosen, non-classic. VRF-12.22-* open.
## Name/profession content cited from 8.9, agreement from 63.11, cancellation
## reasons from 12.23 -- cited, never restated. announcements.txt proves labels
## and routing only, never templates.

const SLOTS: Array[String] = ["name","profession","material","civ","place","count","creature","artifact","job","reason"]
const CLIP_MARKER := ">"
const COUNT_CAP := 9999
const TICKS_PER_DAY := 1200

# family -> {slots in order, absent form, variant ruling (single-template)}
const FAMILIES := {
	"arrivals": {"slots": ["civ","count"], "absent": "optional civ/count delete slot+separator; never name", "variant": "single-template per row"},
	"seasons_weather": {"slots": [], "absent": "no slot", "variant": "single-template per row"},
	"death": {"slots": ["name","profession"], "absent": "profession optional deletes slot+comma; name required", "variant": "single-template per row"},
	"mood": {"slots": ["name","artifact"], "absent": "artifact only on completion; name required", "variant": "single-template per row"},
	"cancellation": {"slots": ["name","profession","job","reason"], "absent": "required suppress+log defect", "variant": "single-template per row"},
}
const TEMPLATES := {
	"arrivals": ["Some migrants have arrived.","A migrant has arrived.","The fortress has attracted no migrants this season.","A caravan from <civ> has arrived.","Merchants have arrived and are unloading their goods.","A diplomat from <civ> has arrived.","An outpost liaison from <civ> has arrived."],
	"death": ["<name> has died.","<name> has been found dead.","<name> has bled to death.","<name> has starved to death.","<name> has died of thirst.","<name> has drowned."],
	"mood": ["<name> is taken by a fey mood!","<name> has claimed a workshop.","<name> has begun a mysterious construction.","<name> has created <artifact>!","<name> has gone stark raving mad!","<name> is melancholy."],
	"weather": ["It has started raining.","The rain has stopped.","It has started snowing.","The snow has stopped.","A blizzard has started.","The blizzard has stopped."],
	"wet_dry": ["The wet season has arrived.","The dry season has arrived."],
}
# STRING denominator: k printed rows, N bounded [k,338], 338 never exact.
static func string_denominator() -> Dictionary:
	var shares := {}
	var k := 0
	for fam in TEMPLATES:
		shares[fam] = (TEMPLATES[fam] as Array).size()
		k += shares[fam]
	return {"k": k, "n_min": k, "n_max": 338, "shares": shares}

const FALLBACK := {"name":"Someone","profession":"worker","material":"unknown material","civ":"an unknown civilization","place":"an unknown place","count":"0","creature":"a creature","artifact":"an artifact","job":"a job","reason":"unknown reason"}

# Numeric slot: bare integer, singular noun at exactly 1 (caller noun), capped.
static func format_count(n: int) -> String:
	if n > COUNT_CAP: return str(COUNT_CAP) + "+"
	return str(maxi(n, 0))

# Single-pass substitution: slot values are literal text; metacharacters in a
# value (<name>, {x}, %s) are never re-scanned as template syntax.
# Wrong-type (non-string/non-int), deleted subject, missing slot -> printed
# fallback per class, never raw placeholder, never crash. Absent optional
# slot (explicit null in `absent`) deletes slot + adjoining separator.
static func render(template: String, values: Dictionary, absent: Array = []) -> Dictionary:
	var out := ""
	var i := 0
	var defect := false
	while i < template.length():
		if template[i] == "<":
			var j := template.find(">", i)
			if j > i:
				var slot := template.substr(i + 1, j - i - 1)
				if SLOTS.has(slot):
					if absent.has(slot):
						# delete adjoining separator already emitted (", " / " from " / " ")
						for sep in [", ", " from ", " "]:
							if out.ends_with(sep):
								out = out.substr(0, out.length() - sep.length())
								break
						i = j + 1
						continue
					var v = values.get(slot, null)
					if slot == "count" and typeof(v) == TYPE_INT:
						out += format_count(v)
					elif typeof(v) == TYPE_STRING and not (v as String).is_empty():
						out += v
					else:
						out += str(FALLBACK[slot])
						defect = true
					i = j + 1
					continue
		out += template[i]
		i += 1
	return {"text": out, "defect": defect}

# Stored form: template ID + slot entity IDs + literal text where no entity
# exists + tick. Rename rule (one rule, all templates): name-at-event literal
# is stored, so a later rename never rewrites history. Truncation display-only.
static func store(template_id: String, entity_ids: Dictionary, literals: Dictionary, tick: int) -> Dictionary:
	return {"template_id": template_id, "entity_ids": entity_ids.duplicate(), "literals": literals.duplicate(), "tick": tick, "rename_rule": "name-at-event"}
static func render_stored(stored: Dictionary) -> Dictionary:
	var parts := str(stored.get("template_id", "")).split(":")
	if parts.size() != 2 or not TEMPLATES.has(parts[0]):
		return {"text": str(FALLBACK["name"]) + " has died.", "defect": true}
	var idx := clampi(int(parts[1]), 0, (TEMPLATES[parts[0]] as Array).size() - 1)
	# missing-slot migration: literals absent -> fallback in render(), never blank/crash
	return render(str(TEMPLATES[parts[0]][idx]), stored.get("literals", {}))

# Time slots: date/deadline mint-stored verbatim; duration render-derived from
# stored tick, floor rounding, boundary tick inclusive. No unruled relative slot.
static func duration_days(stored_tick: int, now_tick: int) -> int:
	return maxi(0, (now_tick - stored_tick) / TICKS_PER_DAY)

# Bottom-line width budget = map columns (6.12 arrangement), exactly 1 row,
# never wraps. Truncation total order: (1) numeric saturation via format_count;
# (2) shorten longest slot value first, one cell at a time, clip marker (1 cell,
# counted in budget) appended to the shortened value, template text preserved;
# (3) slots exhausted (all <=1 cell) -> template text hard-cuts left-to-right
# to budget-1 plus marker; budget<=1 -> marker only (budget 1) or empty (0).
static func bottom_line(template: String, values: Dictionary, budget: int = 80) -> String:
	if budget <= 0: return ""
	var vals := values.duplicate()
	var text := str(render(template, vals)["text"])
	if text.length() <= budget: return text
	if budget == 1: return CLIP_MARKER
	# shorten longest string slot value repeatedly
	while text.length() > budget:
		var longest := ""
		for slot in vals:
			if typeof(vals[slot]) == TYPE_STRING and (vals[slot] as String).length() > (vals.get(longest, "") as String).length():
				longest = slot
		if longest.is_empty() or (vals[longest] as String).length() <= 1:
			break
		var v: String = vals[longest]
		if v.ends_with(CLIP_MARKER): v = v.substr(0, v.length() - 1)
		v = v.substr(0, maxi(0, v.length() - 1)) + CLIP_MARKER
		vals[longest] = v
		text = str(render(template, vals)["text"])
	if text.length() > budget:
		text = text.substr(0, budget - 1) + CLIP_MARKER
	return text

# Wet/dry replaces (never follows) season line only where biome has wet/dry.
static func season_line(wet_dry_biome: bool, wet: bool, ordinary: String) -> String:
	if not wet_dry_biome: return ordinary
	return str(TEMPLATES["wet_dry"][0 if wet else 1])
