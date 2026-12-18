class_name SpeciesRegistry
extends RefCounted
## Prompt 4.7 sole owner: species/caste denominator + animation catalogue
## entry count. Denominator is a FLOOR equation, never an exact total:
## 440 above-ground wild lead rows (134.4-134.6: 148+152+140) + 48 cavern
## lead rows (135.1, itself 48-vs-58 VERIFY) = 488 lead rows; total =
## 488 + R - O, R>=0 remainder, O>=0 overlap unknown, interim-bounded
## [440, 488+R], R=0/O=0 candidate/project-chosen non-classic placeholders
## (VRF-4.7-species-remainder, VRF-4.7-species-overlap, owner 4.7,
## deadline before 51.1). 440/48/488 never adopted as classic denominator.
## Caste rows = bounded species total + 0 extra-caste placeholder
## (VRF-4.7-caste-total). Reconciliation overlap VRF-4.7-reconciliation-
## overlap owner 135.1. Discharge: quoted 0.47.05 creature_*.txt
## transcription diffed both directions. PARTIAL while any row open.
## Shipped rows below are the implemented subset only; species without a
## row do not spawn (load error naming the missing row, never ?/grey).
const LEAD_ABOVE := 440
const LEAD_CAVERN := 48
const LEAD_SUM := 488
const REMAINDER_INTERIM := 0
const OVERLAP_INTERIM := 0
const EXTRA_CASTE_INTERIM := 0
# Animation entry count interim equation (VRF-4.7-animation-entry-count,
# owner 14.4, deadline before 14.4): 30 = 1+1+1+5+1+5+7+1+5+3.
const ANIM_SHARES := {"fluid":1,"fire":1,"magma":1,"density":5,"engraving":1,"construction_growth":5,"machinery":7,"projectile":1,"seasonal_tree":5,"ice":3}
const ANIM_TOTAL := 30
const SPOT := {"cat":"c","cow":"C","dragon":"D","wagon":"W","pond_turtle":"☼","floating_guts":"%"}
static func denominator_text() -> String:
	return "total = 488 lead rows (440+48) + R - O, interim-bounded [440, 488+R], R=0 O=0 placeholders non-classic; PARTIAL"
static func rows() -> Array:
	# species | caste | glyph byte | fg | bg | source
	var out: Array = []
	for id in CreatureTable.SPAWNABLE_SPECIES_IDS:
		var sp: Dictionary = CreatureTable.SPECIES_TABLE.get(id, {})
		out.append({"species":id,"caste":"default","glyph":int(sp.get("glyph",-1)),"fg":int(sp.get("color",-1)),"bg":0,"source":str(sp.get("raw_tile",""))})
	return out
static func spawn_gate(species_id: String) -> String:
	# "" = may spawn; otherwise load-time error naming missing row.
	if not CreatureTable.SPECIES_TABLE.has(species_id):
		return "LOAD ERROR: missing species/caste row: " + species_id
	var sp: Dictionary = CreatureTable.SPECIES_TABLE[species_id]
	if int(sp.get("glyph",-1)) < 0 or int(sp.get("color",-1)) < 0:
		return "LOAD ERROR: species row lacks tile/colour: " + species_id
	return ""
static func anim_row_count() -> int:
	return AnimatedGlyphs.CATALOGUE.size()
static func anim_shares_sum() -> int:
	var s := 0
	for k in ANIM_SHARES: s += int(ANIM_SHARES[k])
	return s
